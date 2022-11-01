From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: 2.16.8 -> 2.22.2, fix debchange editor
Date: Tue, 01 Nov 2022 20:31:55 +0000
Message-ID: <198837.rc1010871724@nixpkgs.nixlore.dev>
In-Reply-To: <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
References: <198837@nixpkgs.nixlore.dev> <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198837#discussion_r1010871724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debian-devscripts/default.nix b/pkgs/tools/misc/debian-devscripts/default.nix
> @@ -53,7 +64,7 @@ in stdenv.mkDerivation rec {
>        wrapProgram "$i" \
>          --prefix PERL5LIB : "$PERL5LIB" \
>          --prefix PERL5LIB : "$out/share/devscripts" \
> -        --prefix PYTHONPATH : "$out/lib/python3.4/site-packages" \
> +        --prefix PYTHONPATH : "$out/lib/${python.libPrefix}/site-packages" \

```suggestion
        --prefix PYTHONPATH : "$out/${python.sitePackages}" \
```
