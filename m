From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nrfutil and dependencies.
Date: Thu, 28 Jul 2022 21:30:34 +0000
Message-ID: <180075.rc932695767@nixpkgs.nixlore.dev>
In-Reply-To: <180075.patch.05d8e4cb6d49@nixpkgs.nixlore.dev>
References: <180075@nixpkgs.nixlore.dev> <180075.patch.05d8e4cb6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180075#discussion_r932695767
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
> @@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1609x17sbfi668jfwyvnfk9z29w6cgzvgv67xcpvpx5jv0czpcdj";
>    };
>  
> +  patches = [
> +     # Fix build with GCC 11
> +    (fetchpatch {
> +      url = "https://github.com/NordicSemiconductor/pc-ble-driver/commit/37258e65bdbcd0b4369ae448faf650dd181816ec.patch";

```suggestion
      name = "gcc11-fix.patch";
      url = "https://github.com/NordicSemiconductor/pc-ble-driver/commit/37258e65bdbcd0b4369ae448faf650dd181816ec.patch";
```
