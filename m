From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] libreswan: add patch for CVE-2023-23009
Date: Sat, 04 Mar 2023 20:32:55 +0000
Message-ID: <219550.rc1125544216@nixpkgs.nixlore.dev>
In-Reply-To: <219550.rc1125540459@nixpkgs.nixlore.dev>
References: <219550@nixpkgs.nixlore.dev> <219550.rc1125540459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219550#discussion_r1125544216
X-GitHub-Login: risicle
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

Does it not just look for substrings? Would have thought it would detect `CVE-2023-23009-libreswan-4.4-4.9.patch`
