From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expat: 2.2.10 -> 2.4.1 (CVE-2013-0340)
Date: Wed, 09 Jun 2021 13:50:19 +0000
Message-ID: <124212.rc648321786@nixpkgs.nixlore.dev>
In-Reply-To: <124212.patch.b4bf80c411ba@nixpkgs.nixlore.dev>
References: <124212@nixpkgs.nixlore.dev> <124212.patch.b4bf80c411ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124212#discussion_r648321786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
> @@ -5,14 +5,13 @@
> [...]
>    src = fetchurl {
> -    url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${name}.tar.xz";
> -    sha256 = "sha256-Xf5Tj4tbY/A+mO2sUg19mmpNIuSC5cltTQb8xUhcJfI=";
> +    url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${pname}-${version}.tar.xz";
> +    sha256 = "sha256-zwMtDbqbkoY2VI4ysyei1msaq2PE9KE90TLC0dLy+2o=";
>    };
>  
>    outputs = [ "out" "dev" ]; # TODO: fix referrers

I think we need to add

```
postPatch = ''
  patchShebangs configure
'';

to fix aarch64.
