From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Tue, 09 Nov 2021 15:58:29 +0000
Message-ID: <144772.rc745760937@nixpkgs.nixlore.dev>
In-Reply-To: <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r745760937
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1255,7 +1255,9 @@ with pkgs;
>  
>    arduino-cli = callPackage ../development/embedded/arduino/arduino-cli { };
>  
> -  arduino-core = callPackage ../development/embedded/arduino/arduino-core { };
> +  arduinoPackages = dontRecurseIntoAttrs (callPackage ../development/embedded/arduino/arduino-core { });

Do you even need this extra scope at this point?
