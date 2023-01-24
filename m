From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 2.9.1 -> 2.9.2
Date: Tue, 24 Jan 2023 19:26:23 +0000
Message-ID: <212467.r1268151931@nixpkgs.nixlore.dev>
In-Reply-To: <212467@nixpkgs.nixlore.dev>
References: <212467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212467#pullrequestreview-1268151931
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't run:
`machine # [   26.600244] postgres[975]: [975] FATAL:  could not load library "/nix/store/1q1py7cbqkizxlpimk6mklka5plwjrd2-postgresql-and-plugins-13.9/lib/timescaledb.so": /nix/store/1q1py7cbqkizxlpimk6mklka5plwjrd2-postgresql-and-plugins-13.9/lib/timescaledb.so: undefined symbol: errstart_cold`

Diff in `//nixpkgs/nixos/tests/postgresql.nix` to test:
```diff
        services.postgresql = {
          enable = true;
          package = postgresql-package;
+         extraPlugins = [ pkgs.timescaledb ];
+         settings.shared_preload_libraries = "timescaledb";
        };
```

P.S. It was already broken before, but with `undefined symbol: table_open` instead, so something has probably changed.
