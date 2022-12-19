From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmImportsDirectory config
Date: Mon, 19 Dec 2022 16:29:44 +0000
Message-ID: <206729.c1357926069@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729#issuecomment-1357926069
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't in the PR but keycloak supports environment variables within the json files see https://www.keycloak.org/server/importExport in the `Using Environment Variables within the Realm Configuration Files` section. If we had a way to pass environment variables to the systemd start. Would this be worth including the in the PR?

I suppose this could be done with `systemd.services.keycloak.environment`, but I'm not sure how useful it is in practice.

> For me personally I like the idea of it overriding every time since this would allow me to declaratively manage users/groups/clients etc but I definitely see how only importing if the realm doesn't exist is valuable (and probably preferred by most). Maybe I add an option for override true/false?

I would love to support declarative realms as well, but in my mind, that would entail having a `settings`-like interface where you can write the realm spec in nix. The json format keycloak uses doesn't feel like it's made to be written manually (it's not documented, afaik, and I'm not sure how stable it is). I think you'd need to use the API to get the level of simplicity required and to be able to get a system where a part of a realm is declarative and another isn't - if a user changes their password, we don't want to reset it when the server restarts, for example.
