From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Wed, 03 Nov 2021 07:44:14 +0000
Message-ID: <144285.rc741675256@nixpkgs.nixlore.dev>
In-Reply-To: <144285.patch.d29948501381@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev> <144285.patch.d29948501381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#discussion_r741675256
X-GitHub-Login: pennae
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

this one should probably stay. not entirely sure why it's there, the only thing we can think of is for putting unifi state on NFS. @erictapen do you know more?
