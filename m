From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Thu, 04 Nov 2021 20:38:52 +0000
Message-ID: <144285.rc743186431@nixpkgs.nixlore.dev>
In-Reply-To: <144285.rc741675256@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev> <144285.rc741675256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#discussion_r743186431
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -136,32 +117,16 @@ in
> [...]
>  
>      systemd.services.unifi = {
>        description = "UniFi controller daemon";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ] ++ systemdMountPoints;
> -      partOf = systemdMountPoints;
> -      bindsTo = systemdMountPoints;
> -      unitConfig.RequiresMountsFor = stateDir;

I use `StateDirectory=` now. This has two effects:

1. No need for any tmpfiles anymore
2. I had to remove the `dataDir` option as bind mounting it to itself inside the state directory caused mount namespace errors. Data is now always stored in `/var/lib/unifi/data`. I think this makes the module simpler and is thus worth it.
