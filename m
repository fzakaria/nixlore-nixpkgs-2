From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tt-rss package: setup missing out of the box
Date: Thu, 03 Nov 2022 04:32:41 +0000
Message-ID: <199299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199299
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tt-rss package has an option, `services.tt-rss.database.createLocally`, which should set up the database locally. It does set up the database, but doesn't initialize the schema. This is awkward.

I'm filing this issue primarily so that the search results for "nixos tt-rss base database schema" will be useful.

Users will see an error message like:

> Base database schema is missing. Either load it manually or perform a migration (update.php --update-schema)

You do need to do this. Enter a `nix-shell -p php`, then switch users to your configured tt-rss user (by default, `sudo -u tt_rss -i`) and run the command `/var/lib/tt-rss/www/update.php --update-schema`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199299
