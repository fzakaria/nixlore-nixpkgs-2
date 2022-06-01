From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Wed, 01 Jun 2022 01:15:07 +0000
Message-ID: <173702.rc886244043@nixpkgs.nixlore.dev>
In-Reply-To: <173702.rc886229447@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.rc886229447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r886244043
X-GitHub-Login: bdd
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

In fact I think we can remove `wrapProgram` from postInstall as well.

```
   postInstall = ''
     # fortify source breaks build since delve compiles with -O0
     wrapProgram $out/bin/dlv \
       --prefix disableHardening " " fortify
```
