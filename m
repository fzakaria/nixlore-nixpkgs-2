From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_drone:_1.6.5_=E2=86=92_1.9.0?=
Date: Fri, 24 Jul 2020 07:05:16 +0000
Message-ID: <93681.rc459884470@nixpkgs.nixlore.dev>
In-Reply-To: <93681.rc459241605@nixpkgs.nixlore.dev>
References: <93681@nixpkgs.nixlore.dev> <93681.rc459241605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93681#discussion_r459884470
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    name = "drone.io-${version}";
> -  version = "1.6.5";
> +  version = "1.9.0";

Nix picks up existing (cached) versions of the `src` and the `vendor` go module dependencies based on the hash from the nix store. It won't notice if e.g. that cached source contains a different version of drone than intended.
