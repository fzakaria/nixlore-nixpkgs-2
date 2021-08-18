From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge-1_x: Remove older version of Deluge
Date: Wed, 18 Aug 2021 12:52:47 +0000
Message-ID: <134448.rc691207192@nixpkgs.nixlore.dev>
In-Reply-To: <134448.rc690438335@nixpkgs.nixlore.dev>
References: <134448@nixpkgs.nixlore.dev> <134448.rc690438335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134448#discussion_r691207192
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -180,12 +180,13 @@ in {
> [...]
> -      if versionAtLeast config.system.stateVersion "20.09" then
> -        pkgs.deluge-2_x
> -      else
> -        pkgs.deluge-1_x
> -    );
> +    assertions = [
> +      { assertion = versionAtLeast config.system.stateVersion "20.09";
> +        message = "stateVersion of 20.09 or greater required for deluge-2_x";

Okay so it suddenly seemed silly to try to explain something I didn't actually understand so I went and asked the Deluge IRC channel if it is safe to upgrade from Deluge 1.x to 2.x in-place.  They said yes.  I assumed the previous `stateVersion` switch was intended to avoid the upgrade for old installs because there was incompatible state (after all, that's what `stateVersion` is for right?).  It seems that was an incorrect assumption.  Now I suppose that it was intended to just be less disruptive by leaving older systems being upgraded on the same version of Deluge they had been using and only give the newer version to new installs (though if so this seems not-entirely correct since I could have been running an older system without Deluge, then upgrade, then decide to start using Deluge ...).

So anyway I think what's correct is to just remove the assertion.
