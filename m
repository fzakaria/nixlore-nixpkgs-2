From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 04:51:59 +0000
Message-ID: <213201.rc1089866242@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089866172@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089866172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089866242
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -82,6 +82,12 @@ let
> [...]
>                # requires octoprint itself during tests
>                doCheck = false;
> +              patches =  [
> +              (pkgs.substituteAll {
> +                src = ./vgencmd.patch;
> +                vcgencmd = "${self.pkgs.libraspberrypi}/bin/vcgencmd";
> +              })
> +            ];

It should theoretically work like that, too. Shall I change it?
