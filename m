From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmod: init at 0.4.0
Date: Sun, 21 Jun 2020 18:20:00 +0000
Message-ID: <91196.rc443243877@nixpkgs.nixlore.dev>
In-Reply-To: <91196.rc443188638@nixpkgs.nixlore.dev>
References: <91196@nixpkgs.nixlore.dev> <91196.rc443188638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91196#discussion_r443243877
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fastmod/default.nix b/pkgs/tools/text/fastmod/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = (stdenv.lib.optional stdenv.isDarwin Security);
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility that makes sweeping changes to large, shared code bases";
> +    homepage = "https://github.com/facebookincubator/fastmod";
> +    license = "Apache-2.0";
> +    maintainers = with maintainers; [ swolchok ];

Thanks for making these changes! Could you change the first line of the message of the commit where you add yourself to `maintainers.nix` to:

```
maintainers: add jduan
```

And then squash all the other commits (the ones for the derivation itself) into one commit with the following initial line in the commit message:

```
fastmod: init at 0.4.0
```

All commit messages in `nixpkgs` follow the same patterns to make it easy to find what was changed when ;).

In the commit history, the commit that adds you to `maintainers.nix` should be ordered before the one where the derivation is added.

If you need help fixing up the history, you can enable *Allow edits and access to secrets by maintainers* on in the rightmost column and let me know, and I can do the cleanup.
