From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Thu, 17 Mar 2022 20:12:23 +0000
Message-ID: <164034.rc829460799@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r829460799
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -350,76 +390,78 @@ sub compare_units {
>      return $ret;
>  }
>  
> -sub handleModifiedUnit {
> -    my ($unit, $baseName, $newUnitFile, $newUnitInfo, $activePrev, $unitsToStop, $unitsToStart, $unitsToReload, $unitsToRestart, $unitsToSkip) = @_;
> +# Called when a unit exists in both the old systemd and the new system and the units
> +# differ. This takes care of what units are to be stopped, restarted, reloaded, started, and skipped.

I don't really understand the meaning of this. Does it "take care" in terms of taking action? If so:

```suggestion
# differ. This takes of stopping, restarting, reloading, starting, and skipping units.
```
