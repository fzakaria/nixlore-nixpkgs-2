From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Wed, 22 Sep 2021 09:25:27 +0000
Message-ID: <136925.rc713759425@nixpkgs.nixlore.dev>
In-Reply-To: <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r713759425
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -9,6 +9,14 @@ in
>  {
>    options.services.snapper = {
>  
> +    snapshotOnBoot = mkOption {

Why not snapshot all existing configs at boot? Doing only a root snapshot on boot seems to be very specific. The name of the config also does not reflect properly that this is only applies to root.
