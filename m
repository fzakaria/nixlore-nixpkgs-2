From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Wed, 14 Jul 2021 18:07:52 +0000
Message-ID: <127245.rc669840880@nixpkgs.nixlore.dev>
In-Reply-To: <127245.rc669036933@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev> <127245.rc669036933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#discussion_r669840880
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/snapraid.nix b/nixos/modules/tasks/snapraid.nix
> @@ -0,0 +1,231 @@
> [...]
> +            ProtectSystem = "strict";
> +            ProtectHome = "read-only";
> +            ReadWritePaths =
> +              # sync requires access to directories containing content files
> +              # to remove them if they are stale
> +              let contentDirs = map dirOf cfg.contentFiles;
> +              in
> +              unique (map (mkPrepend "-") ([ "/var/" ] ++ [ "/media/par" ]

You're right, `/media/par` was leftover. I thought `/var/` was required as that's where SnapRAID appeared to keep its lockfile, but on closer inspection it actually uses the directory of the first content file.
