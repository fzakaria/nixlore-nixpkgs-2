From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 06:19:59 +0000
Message-ID: <236729.rc1329625391@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329375132@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329375132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329625391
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

Yeah. If everyone who uses `sanoid`/`syncoid` was supposed to have these dependencies, then we wuld add them to the package's wrapper.
Besides, this is the snappshoting module, and has nothing to do with receiving, which is what these dependencies would be for.
