From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Tue, 09 Nov 2021 14:07:42 +0000
Message-ID: <126481.rc745648980@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r745648980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/default.nix b/pkgs/applications/backup/timeshift/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rsync
> +  coreutils
> +  mount
> +  umount
> +  psmisc
> +  cron
> +] ++ (lib.lists.optional enableBtrfs btrfs-progs)
> +++ (lib.lists.optional enableGrub grubPackage)

```suggestion
] ++ lib.optional enableBtrfs btrfs-progs
++ lib.optional enableGrub grubPackage
```
