From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 17:04:14 +0000
Message-ID: <249218.rc1296199643@nixpkgs.nixlore.dev>
In-Reply-To: <249218.rc1295412025@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.rc1295412025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1296199643
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -658,13 +691,17 @@ in
>        '';
>      };
>  
> -    isoImage.graphicalGrub = mkOption {

It's not really part of the public interface (it requires importing the module) and it was never in a stable release. So changing that option outright without an `mkRemovedOptionModule` should be fine.

Though I'm not against doing it, if deemed necessary.
