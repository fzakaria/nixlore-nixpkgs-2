From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcftools: patch CVE-2019-5086 and CVE-2019-5087
Date: Sun, 03 Jul 2022 14:02:26 +0000
Message-ID: <179192.rc912491999@nixpkgs.nixlore.dev>
In-Reply-To: <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
References: <179192@nixpkgs.nixlore.dev> <179192.patch.576a97a0d057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179192#discussion_r912491999
X-GitHub-Login: risicle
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
> +      url = "https://github.com/gladk/xcftools/commit/59c38e3e45b9112c2bcb4392bccf56e297854f8a.patch";

```suggestion
      name = "CVE-2019-5086.CVE-2019-5087.patch";
      url = "https://github.com/gladk/xcftools/commit/59c38e3e45b9112c2bcb4392bccf56e297854f8a.patch";
```
