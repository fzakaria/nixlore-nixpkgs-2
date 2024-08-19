From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrct2: Add OpenRCT2 service module
Date: Mon, 19 Aug 2024 20:38:23 +0000
Message-ID: <225867.rc1722323068@nixpkgs.nixlore.dev>
In-Reply-To: <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
References: <225867@nixpkgs.nixlore.dev> <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225867#discussion_r1722323068
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openrct2.nix b/nixos/modules/services/games/openrct2.nix
> @@ -0,0 +1,288 @@
> [...]
> +      description = mdDoc ''The user under which openrct2 runs.'';
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "openrct2";
> +      description = mdDoc ''The group under which openrct2 runs.'';
> +    };

Rather than run all parks under a single user/group, it should be possible to use systemd's `DynamicUser` feature to generate distinct ones for each park, as needed. (the unit's `StateDirectory` would have to be set to the park's `dataDir`)

That would allow dropping the `openrct2` assignments from `nixos/modules/misc/ids.nix`
