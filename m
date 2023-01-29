From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 04:59:20 +0000
Message-ID: <213201.rc1089867016@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089866773@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089866773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089867016
X-GitHub-Login: gador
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

It is a raspberry pi specific program to check internals about the hardware (like throttling). On native devices running something like ubuntu etc it seems to be owned by the `video` group with Mode 0660.
I decided against changing the group to `video` and adding `octoprint` to that group so to give the least privileges to the service, while still maintaining the function to run it.
