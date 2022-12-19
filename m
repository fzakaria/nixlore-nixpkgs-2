From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmImportsDirectory config
Date: Mon, 19 Dec 2022 12:09:07 +0000
Message-ID: <206729.c1357563237@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729#issuecomment-1357563237
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for working on this.

One issue I can see arising from this is file/directory permissions - the service runs with `DynamicUser` set, so there's no globally available user to assign file ownership. We don't want to force the user to make the files world-readable, since they may contain sensitive data.

A solution could be to treat them the same way we already do ssl certificates / keys and create `LoadCredential` entries for all realms. This would change the option type to a list of paths to single-file json realm specifications that we could then copy to `data/import` and start Keycloak with `--import-realm`. This would also mean that the realms wouldn't be overridden on every start, which is probably more useful, since this feature mostly seems like a "restore from a backup" thing you'd want to do once.

Additionally, this should be added to the tests.
