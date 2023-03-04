From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] libreswan: add patch for CVE-2023-23009
Date: Sat, 04 Mar 2023 20:26:19 +0000
Message-ID: <219550.rc1125540459@nixpkgs.nixlore.dev>
In-Reply-To: <219550.patch.612915f4405f@nixpkgs.nixlore.dev>
References: <219550@nixpkgs.nixlore.dev> <219550.patch.612915f4405f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219550#discussion_r1125540459
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -52,6 +53,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-9kLctjXpCVZMqP2Z6kSrQ/YHI7TXbBWO2BKXjEWzmLk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://libreswan.org/security/CVE-2023-23009/CVE-2023-23009-libreswan-4.4-4.9.patch";

I'm not sure if this is actually needed in this case, but I would do
```suggestion
      url = "https://libreswan.org/security/CVE-2023-23009/CVE-2023-23009-libreswan-4.4-4.9.patch";
      name = "CVE-2023-23009.patch";
```
so that [vulnix](https://github.com/flyingcircusio/vulnix#cve-patch-auto-detection) is sure to detect the software has been patched.
