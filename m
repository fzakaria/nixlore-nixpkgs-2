From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Sun, 31 Oct 2021 22:29:52 +0000
Message-ID: <143345.rc739885233@nixpkgs.nixlore.dev>
In-Reply-To: <143345.patch.9c71958cfa5a@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev> <143345.patch.9c71958cfa5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#discussion_r739885233
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -231,49 +222,52 @@ in {
> [...]
>          };
>        }
>        (mkIf cfg.database.postgres.setup {
>          # `plausible' requires the `citext'-extension.
>          plausible-postgres = {
>            after = [ "postgresql.service" ];
> -          bindsTo = [ "postgresql.service" ];
> -          requiredBy = [ "plausible.service" ];

Hmm, whyis this not needed anymore?
