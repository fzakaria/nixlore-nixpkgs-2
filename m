From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adb: switch to android-tools built from source
Date: Sat, 28 Aug 2021 15:31:04 +0000
Message-ID: <136040.rc697883770@nixpkgs.nixlore.dev>
In-Reply-To: <136040.patch.146961e814c2@nixpkgs.nixlore.dev>
References: <136040@nixpkgs.nixlore.dev> <136040.patch.146961e814c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136040#discussion_r697883770
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/adb.nix b/nixos/modules/programs/adb.nix
> @@ -23,8 +23,7 @@ with lib;
>    ###### implementation
>    config = mkIf config.programs.adb.enable {
>      services.udev.packages = [ pkgs.android-udev-rules ];
> -    # Give platform-tools lower priority so mke2fs+friends are taken from other packages first
> -    environment.systemPackages = [ (lowPrio pkgs.androidenv.androidPkgs_9_0.platform-tools) ];

note that `android-tools` has `lowPrio` applied in `all-packages.nix` already
