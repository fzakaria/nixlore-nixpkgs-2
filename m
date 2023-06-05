From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 12:41:01 +0000
Message-ID: <224366.rc1218018108@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1217588123@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1217588123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1218018108
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ankisyncd.nix b/nixos/modules/services/misc/ankisyncd.nix
> @@ -9,22 +9,16 @@ let
> [...]
> -
> -      base_url = "/sync/";
> -      base_media_url = "/msync/";
>      };
> -  });
> +    paths.root_dir = stateDir;
> +    # encryption.ssl_enable / cert_file / key_file
> +  };

Either mkMerge (mkDefault the defaults) or use the built-in update operator (`//`). First would probably be cleaner.

Not a hard requirement; I won't block on this.
