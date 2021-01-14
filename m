From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Struggling to use initialScript + ensureDatabases + ensureUsers (postgresql)
Date: Thu, 14 Jan 2021 02:39:00 +0000
Message-ID: <109273.c759886976@nixpkgs.nixlore.dev>
In-Reply-To: <109273@nixpkgs.nixlore.dev>
References: <109273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109273#issuecomment-759886976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, wait, is this your full database, not just the schema? This script is meant initialise the database: schemas, users and permissions, not to load data.

Yes, it has schema and data.

> Be very careful because by using initialScript you're copying the script into the Nix store. Besides being very inefficient (you will probably run into trouble with gigabyte-sized files), you are exposing it world-readable, meaning any local user will be able to read the database by looking into /nix/store/<hash>-database.sql.

Excelent, thank you.

> I'm not a NixOps user so I don't know if there is an official method to copy over files, but this is definitely not correct.
> If you want to automate this step, I would perhaps mount a network filesystem and/or write a one-shot service to copy the files from it.

Nixops has the has the scp command, so this can be used in a makefile for that:
```
populatedb:
	nixops scp -d myproject --to myproject  ./database.sql /
	nixops ssh -d myproject myproject "sudo -u datastore psql < /datastore.sql && rm /datastore.sql"
```
But nixops seemed so powerfull, I was trying to explore it's limits more or less to define the cleanest possible workflow or "practices".

Thanks again.
