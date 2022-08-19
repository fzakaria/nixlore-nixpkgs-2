From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 00:19:53 +0000
Message-ID: <181171.rc949698064@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949698064
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sparkleshare/default.nix b/pkgs/applications/version-management/sparkleshare/default.nix
> @@ -55,20 +55,18 @@ stdenv.mkDerivation rec {
> [...]
> -            openssh
>              openssl
> -            xdg-utils
> -          ];
> -        }}/bin \
> +          ]
> +        } \
> +        --suffix PATH ${lib.makeBinPath [

The build fails right now:

```suggestion
        --suffix PATH : ${lib.makeBinPath [
```
