From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Wed, 03 Nov 2021 10:07:22 +0000
Message-ID: <144285.rc741778327@nixpkgs.nixlore.dev>
In-Reply-To: <144285.rc741675256@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev> <144285.rc741675256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#discussion_r741778327
X-GitHub-Login: erictapen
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

I think it should be the the norm for our services to have a `RequiresMountsFor` for the state directory, as it helps with all kinds of setups.

Luckily systemd is so smart to add that automatically, if `WorkingDirectory` is set. From `systemd.exec(5)`:

```
       •   Units with WorkingDirectory=, RootDirectory=, RootImage=, RuntimeDirectory=, StateDirectory=, CacheDirectory=,
           LogsDirectory= or ConfigurationDirectory= set automatically gain dependencies of type Requires= and After= on all
           mount units required to access the specified paths. This is equivalent to having them listed explicitly in
           RequiresMountsFor=.
```
