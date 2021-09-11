From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: Add transformation matrix option
Date: Sat, 11 Sep 2021 20:50:09 +0000
Message-ID: <137336.rc706670268@nixpkgs.nixlore.dev>
In-Reply-To: <137336.rc706627394@nixpkgs.nixlore.dev>
References: <137336@nixpkgs.nixlore.dev> <137336.rc706627394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137336#discussion_r706670268
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -163,6 +163,15 @@ let cfg = config.services.xserver.libinput;
>            '';
>        };
>  
> +      transformationMatrix = mkOption {
> +        type = types.nullOr types.str;

It could be, but it would be inconsistent with other options in the module (see for example calibrationMatrix). I think if we want to do it like this then calibrationMatrix should be changed as well.

But also, this option is not well documented upstream and it's possible doing it this way would prevent setting some legitimate values. At least I would prefer if someone more familiar with libinput would weigh in before changing this.
