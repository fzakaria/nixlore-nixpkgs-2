From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 17:17:57 +0000
Message-ID: <98917.rc502569249@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc502336298@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc502336298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502569249
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KevinOConnor";
> +    repo = "klipper";
> +    rev = "v${version}";
> +    sha256 = "1ijy2ij9yii5hms10914i614wkjpsy0k4rbgnm6l594gphivdfm7";
> +  };
> +
> +  sourceRoot = "source/klippy";

Klipper is two projects in one. There is the klipper firmware and the klipper daemon. The firmware is unlikely to ever end up nixpkgs as it spits out a `.bin` that you then manually either flash to your board, or put in an SD card with a certain name, depending on the board. The daemon is what _is_ being packaged here and does much of the 3D printer computations and talks to the firmware on the controller. 

It was suggested on IRC to call this `klipper-klippy` but I don't see us packaging the firmware, and so don't see the point. For reference, I did go through the trouble of making a Nix drv that builds the firmware https://github.com/lovesegfault/voronix/blob/master/klipper.nix, I just don't think it belongs in nixpkgs.
