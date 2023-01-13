From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 09:09:03 +0000
Message-ID: <209733.rc1069117314@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1068867117@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1068867117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069117314
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +  config = lib.mkIf config.programs.qdmr.enable {
> +    services.udev.packages = [ pkgs.qdmr ];
> +    environment.systemPackages = [ pkgs.qdmr ];
> +    #users.groups.dialout = {};

What are you asking?
If you are wondering why it enables the package twice:
```
    services.udev.packages = [ pkgs.qdmr ];
    environment.systemPackages = [ pkgs.qdmr ];
```
then the answer is to get udev rules and have the package enabled, if you just activate the package with ``` environment.systemPackages = [ pkgs.qdmr ]; ``` the package works but it's missing the udev rules and you need those because this is a program to flash dmr-radios over usb. If you only activate the ``` services.udev.packages = [ pkgs.qdmr ]; ``` you won't get the bins, .desktop file, icons and anything else the program needs to work copied.
Thats the whole point of having a module as wrapper
The user needs to add them self to the dialout group for the udev rules to apply that's why there is the commented out line.
