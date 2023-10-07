From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 07 Oct 2023 03:48:10 +0000
Message-ID: <236729.rc1349454658@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329375132@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329375132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1349454658
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -199,6 +199,13 @@ in
>        after = [ "zfs.target" ];
>        startAt = cfg.interval;
>      };
> +
> +    # Put those packages in the global environment
> +    # so that syncoid can find them when targeting this host through ssh.
> +    environment.systemPackages = with pkgs; [

Yes, you are right, also about the last part. Still, you will have to (or at least _really_ should) set a dedicated remote SSH user anyway. That users shell profile is where these packages should be added to.
To keep people from forgetting to do so, I think there should be a module that sets up the syncoid remote users correctly.
