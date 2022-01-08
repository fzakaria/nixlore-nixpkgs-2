From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody-filer: init at unstable-2021-05-24
Date: Sat, 08 Jan 2022 12:52:48 +0000
Message-ID: <153986.rc780666392@nixpkgs.nixlore.dev>
In-Reply-To: <153986.patch.8956803ade4f@nixpkgs.nixlore.dev>
References: <153986@nixpkgs.nixlore.dev> <153986.patch.8956803ade4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153986#discussion_r780666392
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    users.groups.prosody-filer = {
> +      gid = config.ids.gids.prosody-filer;
> +    };
> +
> +    systemd.services.prosody-filer = {
> +      description = "Prosody file upload server";
> +      wantedBy = [ "multi-user.target" ];

maybe an `after = [ "network.target" ];` would also be useful here to avoid spurious start failures when the network isn't fully up yet
