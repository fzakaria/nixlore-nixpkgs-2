From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 16:01:00 +0000
Message-ID: <124055.rc637566986@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637466722@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637466722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637566986
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +    systemd.services = mkMerge [
> +      {
> +        plausible = {
> +          inherit (pkgs.plausible.meta) description;
> +          documentation = [ "https://plausible.io/docs/self-hosting" ];
> +          wantedBy = [ "multi-user.target" ]
> +            ++ optional cfg.database.clickhouse.setup "clickhouse.service"
> +            ++ optional cfg.database.postgres.setup "postgresql.service";

Hmm, at first I'll have to re-read the `systemd.unit`-manpages, I always forget the (slight) differences. But good point, I'm not really sure right now if a `WantedBy` actually makes sense here!
