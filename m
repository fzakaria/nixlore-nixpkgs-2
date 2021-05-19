From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 16:44:00 +0000
Message-ID: <123535.rc635414932@nixpkgs.nixlore.dev>
In-Reply-To: <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.patch.49f87c80f03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r635414932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -300,6 +300,9 @@ rec {
>     *     |       `-- stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
>     * ...
>     *
> +   * # creates multiple outputs, each the result of combining the corresponding outputs of the paths

This comment is a bit imprecise as, like before, the `out` output of the environment will contain the primary output (first item in `outputs` list) when passed package attribute. Or even specific output when passed that.

Try:

```ShellSession
$ nix-build -E 'with import ./. {}; symlinkJoin { name = "env"; paths = [ glib.dev ]; }'
$ nix-build -E 'with import ./. {}; symlinkJoin { name = "env"; paths = [ glib ]; }'
```
