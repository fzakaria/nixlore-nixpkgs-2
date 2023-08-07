From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EdgeDB
Date: Mon, 07 Aug 2023 09:07:53 +0000
Message-ID: <179635.c1667484369@nixpkgs.nixlore.dev>
In-Reply-To: <179635@nixpkgs.nixlore.dev>
References: <179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179635#issuecomment-1667484369
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, `edgedb-cli` is THE way to get EdgeDB and run an instance:
> 
> ```
> The edgedb command-line interface (CLI) provides an idiomatic way to install EdgeDB, spin up local instances, open a REPL, execute queries, manage auth roles, introspect schema, create migrations, and more.
> 
> ---
> 
> 
> Once installed, the edgedb command can be used to install, uninstall, upgrade, and interact with EdgeDB server instances.
> 
> You can uninstall EdgeDB server or remove the edgedb command at any time.
> ```
> 
> From: https://www.edgedb.com/docs/cli/index

No, it's not, there is edgedb-server. edgedb-cli just downloads it: https://github.com/edgedb/edgedb/releases/tag/v3.0

Example: 
```nix
pkgs.stdenv.mkDerivation {
  name = "edgedb-server";
  nativeBuildInputs = [pkgs.zstd];
  src = pkgs.fetchurl {
    url = "https://packages.edgedb.com/archive/x86_64-unknown-linux-gnu/edgedb-server-3.2+bb17a05.tar.zst";
    sha256 = "08kpz8f4pnjj6pwb2jxyhiavnrih19h4vdwhyn8i77b72gzx6q8r";
  };
  installPhase = ''
    ls -a .
    mkdir $out
    mv ./* $out
  '';
};
```
