From: "Lloir" <Lloir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Tue, 13 Jun 2023 12:04:54 +0000
Message-ID: <236890.c1589170393@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1589170393
X-GitHub-Login: Lloir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made my own patch according to what @CobaltCause did: https://gist.githubusercontent.com/matejc/9be474fa581c1a29592877ede461f1f2/raw/83886917153fcba127b43d9a94a49b3d90e635b3/fix-db-migrations.patch
> 
> So the complete "correct" workaround would be something like:
> 
> ```nix
> {
>   systemd.services.lemmy.environment.LEMMY_DATABASE_URL = pkgs.lib.mkForce "postgres:///lemmy?host=/run/postgresql&user=lemmy";
>   services.lemmy = {
>     enable = true;
>     database.createLocally = true;
>     settings = {
>       hostname = "localhost";
>     };
>   };
>   nixpkgs.overlays = [(self: super: {
>     lemmy-server = super.lemmy-server.overrideAttrs (old: {
>       patches = (old.patches or []) ++ [(super.fetchpatch {
>         name = "fix-db-migrations.patch";
>         url = "https://gist.githubusercontent.com/matejc/9be474fa581c1a29592877ede461f1f2/raw/83886917153fcba127b43d9a94a49b3d90e635b3/fix-db-migrations.patch";
>         hash = "CHANGEME";
>       })];
>     });
>   })];
> }
> ```

Sorry to be dumb, where does this go? Having same issues with ansible version
