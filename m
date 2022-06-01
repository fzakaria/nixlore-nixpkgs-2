From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Wed, 01 Jun 2022 00:29:17 +0000
Message-ID: <173702.rc886229447@nixpkgs.nixlore.dev>
In-Reply-To: <173702.patch.032f261fae00@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.patch.032f261fae00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r886229447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -17,7 +17,20 @@ buildGoModule rec {
> [...]
>  
> -  checkFlags = [ "-short" ];
> +  preCheck = ''
> +    XDG_CONFIG_HOME=$(mktemp -d)
> +
> +    # The tests use -O0 which is not compatible with -D_FORTIFY_SOURCE.
> +    NIX_HARDENING_ENABLE=''${NIX_HARDENING_ENABLE/fortify/}
> +  '';

```suggestion
  hardeningDisable = [ "fortify" ];

  preCheck = ''
    XDG_CONFIG_HOME=$(mktemp -d)
  '';
```
