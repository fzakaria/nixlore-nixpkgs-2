From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 12:25:50 +0000
Message-ID: <224366.rc1218000637@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1217588123@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1217588123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1218000637
X-GitHub-Login: martinetd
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

I had a quick look at the anki protocol and it's a real monster (some binary data sent as post to get a key, then some more binary data including the key to get stats like last modfcations etc.

Can probably just replay something straight out of tcpdump through curl but I have no idea how fragile that'll be, I'll just slack for now.

Also didn't do free form yet -- I didn't remember how to integrate existing felds in the free form nicely and ran out of time for today; might do it later but imo it's orthogonal enough that we don't need to do it now (perfect is the enemy of good etc); I'd rather do in a later PR to keep things separate.
