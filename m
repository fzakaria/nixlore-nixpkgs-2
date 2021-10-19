From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Perl with GDBM
Date: Tue, 19 Oct 2021 11:49:57 +0000
Message-ID: <142105.rc731780348@nixpkgs.nixlore.dev>
In-Reply-To: <142105.patch.7a98538f4312@nixpkgs.nixlore.dev>
References: <142105@nixpkgs.nixlore.dev> <142105.patch.7a98538f4312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105#discussion_r731780348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -539,7 +539,7 @@ with pkgs;
>              fetchurl = stdenv.fetchurlBoot;
>            };
>          });
> -        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; };
> +        perl = buildPackages.perl.override { gdbm = null; fetchurl = stdenv.fetchurlBoot; };

```suggestion
        perl = buildPackages.perl.override {
          gdbm = null;
          fetchurl = stdenv.fetchurlBoot;
        };
```
That looks fancier. Also I would prefer if we don't overwrite random packages to null.
