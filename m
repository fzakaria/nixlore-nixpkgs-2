From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Mon, 18 Sep 2023 23:17:24 +0000
Message-ID: <236729.rc1329375132@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.920191e0f40b@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.920191e0f40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329375132
X-GitHub-Login: lopsided98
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

I guess this is mostly harmless if they aren't used, but I'm not sure it makes sense to assume anyone running sanoid will also be using the machine as a syncoid target. Personally, I only add these packages for a single user on my target machines, just because it seems tidier.
