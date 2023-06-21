From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix build on x86_64-darwin
Date: Wed, 21 Jun 2023 11:12:52 +0000
Message-ID: <238914.rc1236814816@nixpkgs.nixlore.dev>
In-Reply-To: <238914.patch.237bd856cfb1@nixpkgs.nixlore.dev>
References: <238914@nixpkgs.nixlore.dev> <238914.patch.237bd856cfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238914#discussion_r1236814816
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30941,8 +30941,8 @@ with pkgs;
>  
>    welle-io = libsForQt5.callPackage ../applications/radio/welle-io { };
>  
> -  wireshark = callPackage ../applications/networking/sniffers/wireshark {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices SystemConfiguration;
> +  wireshark = darwin.apple_sdk_11_0.callPackage ../applications/networking/sniffers/wireshark {

Why is it necessary to use a custom `callPackage` for darwin support?
