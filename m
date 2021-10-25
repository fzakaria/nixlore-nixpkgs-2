From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 20:13:52 +0000
Message-ID: <133604.rc735926918@nixpkgs.nixlore.dev>
In-Reply-To: <133604.patch.06dfd3415b30@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.patch.06dfd3415b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r735926918
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -22,6 +31,16 @@ fetchurl ({
>        echo "error: Fetched patch file '$out' is empty!" 1>&2
>        exit 1
>      fi
> +
> +    ${decode} < "$out" > "$tmpfile"
> +    if [ ! -s "$tmpfile" ]; then
> +        echo "Failed to decode patch with command \"${decode}\"" >&2

```suggestion
        echo "Failed to decode patch with command \""${lib.escapeShellArg decode}"\"" >&2
```

We should probably `"${lib.escapeShellArg decode}"` in the error message. If a complex `decode` invocation is used, it could subtly break the build with a hard to trace bash parse-time failure.

And yes, exiting the quote here is needed.

```
nix-repl> lib.escapeShellArg "this is a test"
"'this is a test'"
```

It's because `lib.escapeShellArg` escapes with single-quotes, which don't work when you're in a double-quoted string.
