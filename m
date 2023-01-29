From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 04:58:36 +0000
Message-ID: <213201.rc1089866956@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089866773@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089866773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089866956
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -209,6 +215,15 @@ let
>                  rm pytest.ini
>                '';
>  
> +              udevRules = ''
> +                # Change /dev/vchiq from root:root 0600 to root:dialout  0660 for vcgencmd to work
> +                SUBSYSTEM=="vchiq", GROUP="dialout", MODE="0660"

https://raspberrypi.stackexchange.com/a/54590
The post suggests that vchiq is a decently dangerous interface to expose to random programs, hence the somewhat restrictive permissions by default. Not sure if we really want to loosen that permission.
