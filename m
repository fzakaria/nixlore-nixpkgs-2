From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 15:27:32 +0000
Message-ID: <243062.rc1262727715@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262727715
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,83 @@
> [...]
> +      function handle_sigint {
> +        kill $child_pid
> +        wait
> +        rm -rf $tmpdir
> +        exit 0
> +      }
> +
> +      trap handle_sigint SIGINT

```suggestion
      trap 'rm -rf "$tmpdir"' EXIT
```
should also run on any other exit reason. at that point the function name is no longer quite correct, and since it's a single line we can just inline it too
