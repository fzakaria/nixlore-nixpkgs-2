From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Mon, 23 Oct 2023 20:29:31 +0000
Message-ID: <258489.c1775970125@nixpkgs.nixlore.dev>
In-Reply-To: <258489@nixpkgs.nixlore.dev>
References: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489#issuecomment-1775970125
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue isn't version specific. I'm also having the same issue. Instead, I replaced it with FerretDB.

Here's a Flakes configuration I've come up with:
```nix
{
  description = "Simple URL shortener";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = inputs@{ flake-parts, ... }:
  flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [
      "x86_64-linux"
      "x86_64-darwin"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    perSystem = { config, self', inputs', pkgs, system, ... }: {
      devShells.default = with pkgs; mkShell {
        buildInputs = ([
          nodejs_20
          ferretdb
          postgresql
        ]) ++ (with nodePackages; [
            pnpm
        ]);

        shellHook = ''
          export PGHOST=$PWD/.postgres
          export PGDATA=$PGHOST/data 
    	  export PGDATABASE=postgres 
          export PGLOG=$PGHOST/postgres.log
          export LANG="en_US.UTF-8"
          
          mkdir -p $PGHOST                  

          if [ ! -d $PGDATA ]
          then                              
            initdb -U username -W
          fi                                
                                           
          if ! pg_ctl status
          then
            pg_ctl start -l $PGLOG -o "--unix_socket_directories='$PGHOST'"
          fi

          if ! psql -U username --list | grep -q ferretdb
          then
            createdb -U username ferretdb
          fi

          ferretdb&

          trap "pg_ctl stop && pkill ferretdb" EXIT
      	'';
      };
    };
  };
}
```
