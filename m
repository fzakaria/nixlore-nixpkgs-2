From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Fri, 21 Jul 2023 15:02:57 +0000
Message-ID: <243062.rc1270783651@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1270783651
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,120 @@
> [...]
> +      function handle_exit {
> +        if [[ -e "$out_link" ]]; then
> +          unlink $out_link
> +        fi
> +        rm -rf "$tmpdir"
> +      }
> +
> +      tmpdir=$(mktemp -d)

```suggestion
      tmpdir=$(mktemp -d)
      trap handle_exit EXIT
```
