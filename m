From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 21:42:39 +0000
Message-ID: <236890.c1585155315@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1585155315
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working workaround:
```
  systemd.services.lemmy.environment.RUST_BACKTRACE = "full";
  systemd.services.lemmy.environment.LEMMY_DATABASE_URL = pkgs.lib.mkForce "postgres:///lemmy?host=/run/postgresql&user=lemmy";
  services.lemmy = {
    enable = true;
    database.createLocally = true;
    settings = {
      hostname = "localhost";
    };
  };
  nixpkgs.overlays = [(self: super: {
    lemmy-server = super.lemmy-server.overrideAttrs (old: {
      patches = (old.patches or []) ++ [(super.fetchpatch {
        name = "fix-db-migrations.patch";
        url = "https://raw.githubusercontent.com/nix-community/nur-combined/dfe6c70c76681ad80fd566aeedd73189dd38cdc2/repos/colinsane/pkgs/patched/lemmy-server/fix-db-migrations.patch";
        hash = "sha256-zJ+3rkUtBogW8A4bH6jfBuNQbDiAoV68wxXfynda31A=";
      })];
    });
  })];
```
