From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 04:50:57 +0000
Message-ID: <213201.rc1089866172@nixpkgs.nixlore.dev>
In-Reply-To: <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089866172
X-GitHub-Login: NickCao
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

Can't we just do
```
  substituteInPlace octoprint_pi_support/__init__.py --replace /usr/bin/vcgencmd ${self.pkgs.libraspberrypi}/bin/vcgencmd
```
in postPatch
