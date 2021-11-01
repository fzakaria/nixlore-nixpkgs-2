From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Mon, 01 Nov 2021 00:07:00 +0000
Message-ID: <143345.rc739896426@nixpkgs.nixlore.dev>
In-Reply-To: <143345.rc739885233@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev> <143345.rc739885233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#discussion_r739896426
X-GitHub-Login: happysalada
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

My bad for not detailing a bit more.
bindsTo is just a strong form of requires, where if the required dependency stops, then the dependency stops as well. It doesn't really make sense for a setup script that just runs for several seconds (IMO). Open to discussion of course.
requiredBy, is usually never used in the configuration settings directly and is just the symetric of required.
https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Mapping%20of%20unit%20properties%20to%20their%20inverses
(from the Note section).
Perhaps I read that in the wrong way. Open for discussions as well.
