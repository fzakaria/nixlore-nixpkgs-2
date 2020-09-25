From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_13: init at 13.0
Date: Fri, 25 Sep 2020 07:57:53 +0000
Message-ID: <98696.r496192704@nixpkgs.nixlore.dev>
In-Reply-To: <98696@nixpkgs.nixlore.dev>
References: <98696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98696#pullrequestreview-496192704
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` OK, I also ran `nixos/tests/postgresql.nix` and `nixos/tests/postgis.nix` (modified to use pg13).

However, out of the box `psql` does not seem to use the proper socket to connect to my already running pg12 instance:

```
$ /nix/store/pph45kx06zd1hiihdwdx61977a3b6m0r-postgresql-13.0/bin/psql 
psql: error: could not connect to server: could not connect to server: No such file or directory
        Is the server running locally and accepting
        connections on Unix domain socket "/tmp/.s.PGSQL.5432"?
```

When the socket is correctly specified, everything is fine:

```
$ /nix/store/pph45kx06zd1hiihdwdx61977a3b6m0r-postgresql-13.0/bin/psql -h /run/postgresql
psql (13.0, server 12.4)
Type "help" for help.

lsix=#
```
