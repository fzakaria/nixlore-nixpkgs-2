From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: fix darwin intel build
Date: Wed, 24 May 2023 22:36:19 +0000
Message-ID: <233597.rc1204821844@nixpkgs.nixlore.dev>
In-Reply-To: <233597.rc1204765193@nixpkgs.nixlore.dev>
References: <233597@nixpkgs.nixlore.dev> <233597.rc1204765193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233597#discussion_r1204821844
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21743,8 +21743,8 @@ with pkgs;
>      udev = systemdMinimal;
>    };
>  
> -  libfilezilla = callPackage ../development/libraries/libfilezilla {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices;
> +  libfilezilla = darwin.apple_sdk_11_0.callPackage ../development/libraries/libfilezilla {

The default SDK is 10.12, it doesn't contain futimens, so we need a higher one.
