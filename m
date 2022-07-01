From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcftools: patch CVE-2019-5086 and CVE-2019-5087
Date: Fri, 01 Jul 2022 13:38:57 +0000
Message-ID: <179192.rc911972485@nixpkgs.nixlore.dev>
In-Reply-To: <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
References: <179192@nixpkgs.nixlore.dev> <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179192#discussion_r911972485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcftools/default.nix b/pkgs/tools/graphics/xcftools/default.nix
> @@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpng perl gettext ];
>  
> -  patchPhase = ''
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/j-jorge/xcftools/pull/15.patch";

```suggestion
      url = "https://github.com/j-jorge/xcftools/commit/59c38e3e45b9112c2bcb4392bccf56e297854f8a.patch";
```
