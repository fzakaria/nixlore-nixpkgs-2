From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: add jq and systemd to PATH of makoctl
Date: Fri, 24 Mar 2023 23:20:18 +0000
Message-ID: <217830.rc1148139259@nixpkgs.nixlore.dev>
In-Reply-To: <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
References: <217830@nixpkgs.nixlore.dev> <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217830#discussion_r1148139259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
> @@ -22,6 +22,13 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  preFixup = ''
> +      # make sure busctl and jq are available
> +      gappsWrapperArgs+=(
> +        --prefix PATH : "${lib.makeBinPath [ systemd jq ]}"
> +      )
> +    '';

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --suffix PATH : "${lib.makeBinPath [ systemd /* for busctl */ jq ]}"
    )
  '';
```
