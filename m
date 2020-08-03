From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Mon, 03 Aug 2020 08:04:02 +0000
Message-ID: <93654.rc464255424@nixpkgs.nixlore.dev>
In-Reply-To: <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev> <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#discussion_r464255424
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -35,7 +35,26 @@ in
> [...]
> +            exit 0
> +          else
> +            versions=$(find /var/lib/${StateDirectory}/database/ -maxdepth 1 -mindepth 1 | sort -r)
> +            for version in versions;
> +            do
> +              if [ -d "$version" ]; then
> +                if find "$version" -mindepth 1 -print -quit 2>/dev/null | grep -q .; then;
> +                  cp -r "$version" /var/lib/${StateDirectory}/database/${db_version}

If we have this sort of thing, I guess we might want a clean-up mechanism (or not, I really do not know). Maybe drop all but 2 most recent?
