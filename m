From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 10:33:10 +0000
Message-ID: <155851.c1107449300@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107449300
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About SQLite, that seems to be (from Nixpkgs point of view) more of a way to generate (possibly the same) JSON, not something happenning during the evaluation, right?

Well I'm thinking something like:

```nix
let 
  packagesDB = fetchurl { url = "https://quicklisp.org/packages.sqlite"; hash = "..."; };
  packagesJSON = pkgs.runCommand "packages.json" {} ''
    ${pkgs.sqlite}/bin/sqlite3 -readonly -json ${packagesDB} "select * from packages" > $out
  '';
in builtins.fromJSON (builtins.readFile "${packagesJSON}")
```

Again, advantage would be having ACID + SQLite performance to help maintain the large package database, rather than editing JSON by itself (which can easily be generated almost instantly - `select * from system_view` takes 50ms on this [packages.sqlite](https://galkowski.xyz/packages.sqlite) for 5k packages)

This could be skipped and let's just distribute the json file directly, but it's another manual step... Not sure.
