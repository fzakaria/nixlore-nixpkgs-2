From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 10:24:05 +0000
Message-ID: <167153.rc841585949@nixpkgs.nixlore.dev>
In-Reply-To: <167153.rc841573250@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.rc841573250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841585949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -284,71 +284,107 @@ in rec {
> [...]
> -        '';
> -      };
> +    jobScripts = mkOption {
> +      type = with types; coercedTo path singleton (listOf path);
> +      internal = true;
> +      description = "A list of all job script derivations of this unit";
> +      default = [];
> +    };

I guess those could add to `system.extraDependencies`, but it seems a little pointless.

It's ok to leave this as an implementation detail. It's `internal`.
