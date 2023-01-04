From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-3_4, mongodb-3_6: drop
Date: Wed, 04 Jan 2023 18:59:33 +0000
Message-ID: <207382.c1371303817@nixpkgs.nixlore.dev>
In-Reply-To: <207382@nixpkgs.nixlore.dev>
References: <207382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1371303817
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for anyone dropping by:

This harsh update from version 3.4 to 6.0 breaks `unifi` which uses `pkgs.mongodb` by default. 
For the next time, can we please update more gradually? I know, mongodb 3.4 is EOL for quite some time now, but other services and packages depend on it and should have more gradually move to the new version to allow the updates to not break the database.

For others who noticed the database getting corrupted:

```
nix-shell -p mongodb-3_4 mongodb-tools
mongod --dbpath /var/lib/unifi/data/db  --logpath /var/log/unifi/repair.log --repair
mongod --dbpath /var/lib/unifi/data/db  --logpath /var/log/unifi/repair.log --journal --fork
mongodump --out=/root/mongodump
pkill mongod
exit
nix-shell -p mongodb-4_2 mongodb-tools
# remove old data dir and recreate it
mv /var/lib/unifi/data/db /var/lib/unifi/data/db_bak
mkdir /var/lib/unifi/data/db
mongod --dbpath /var/lib/unifi/data/db  --logpath /var/log/unifi/repair.log --journal --fork
mongorestore /root/mongodump
pkill mongod
nix-shell -p mongodb-5_0 mongodb-tools
(rinse and repeat)
nix-shell -p mongodb-6_0 mongodb-tools
(rinse and repeat)
```
I'm not sure whether thes gradual procedure is necessary, but at least it works.

EDIT:
It seems to be an isolated problem with `unifi` which defaults to `pkgs.mongodb`. This should obviously be fixed in the unifi service to be a fixed version
