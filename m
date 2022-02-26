From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Sat, 26 Feb 2022 11:25:21 +0000
Message-ID: <161521.c1052038324@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#issuecomment-1052038324
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to split out the python config generator into it's own type in pkgs/build-support/formats.nix?

Do you mean pkgs/pkgs-lib/formats.nix? 
I don't believe so. Looking at the directory `/var/lib/pgadmin` I only see a `pgadmin4.db` file (a sqlite file), which contains the config. 
Even if we add a config-to-sql generator to formats.nix: We'd still add the clear password to the service-configuration.  Also the config file includes a whole lot more than just the user and (hashed) password. 

I think it makes sense to let pgadmin create its own config database. Can we make sure the user runs it (interactively) the first time?
