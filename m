From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: Patch test OPEN_MAX limit assumption
Date: Wed, 10 Nov 2021 16:09:49 +0000
Message-ID: <145371.rc746744811@nixpkgs.nixlore.dev>
In-Reply-To: <145371.patch.bd23ca01dd6a@nixpkgs.nixlore.dev>
References: <145371@nixpkgs.nixlore.dev> <145371.patch.bd23ca01dd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145371#discussion_r746744811
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -20,6 +21,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Z2nruyowC3NG4Wb8AFBL0PME/zp9D7SwQdMSl6VjH/w=";
>    };
>  
> +  patches = [ (fetchpatch {
> +      url = "https://github.com/OSGeo/PROJ/commit/ac113a8898cded7f5359f1edd3abc17a78eee9b4.patch";

```suggestion
      name = "fix-capi-test-open-max-limit.patch";
      url = "https://github.com/OSGeo/PROJ/commit/ac113a8898cded7f5359f1edd3abc17a78eee9b4.patch";
```
