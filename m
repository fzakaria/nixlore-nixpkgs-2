From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmImportsDirectory config
Date: Mon, 19 Dec 2022 14:30:17 +0000
Message-ID: <206729.c1357757475@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729#issuecomment-1357757475
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz thanks for getting back!

> One issue I can see arising from this is file/directory permissions - the service runs with DynamicUser set, so there's no globally available user to assign file ownership. We don't want to force the user to make the files world-readable, since they may contain sensitive data.

This isn't in the PR but keycloak supports environment variables within the json files see https://www.keycloak.org/server/importExport in the `Using Environment Variables within the Realm Configuration Files` section. If we had a way to pass environment variables to the systemd start. Would this be worth including the in the PR?

> This would also mean that the realms wouldn't be overridden on every start, which is probably more useful, since this feature mostly seems like a "restore from a backup" thing you'd want to do once.

For me personally I like the idea of it overriding every time since this would allow me to declaratively manage users/groups/clients etc but I definitely see how only importing if the realm doesn't exist is valuable (and probably preferred by most). Maybe I add an option for override true/false? 

> Additionally, this should be added to the tests.

Will work on this once we have the scope down.
