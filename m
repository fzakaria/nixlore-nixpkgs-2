From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Tue, 13 Jun 2023 15:05:50 +0000
Message-ID: <237544.c1589498597@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1589498597
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was not really a problem to begin with and so the last PR did not fix anything. It just introduced a regression.

Looking at the DB connection string is not enough either. People could still use a local bouncer/HA configuration/proxy. If someone really wants this, they can add it easily. Removing it however is not that easy due how config merging works. Stuff like `requires` should really only be used if it was explicitly stated by the user since it introduces side effects to the imperative management.

The `after` declaration does not do any harm and can stay. This (`after` and no `require`) is the best practice and just like every other NixOS service is currently doing it (as well as services for other distros).

If it is OK with everyone I am for merging this PR and after I will cherry pick it onto 23.05 so we get rid of this regression. If @happysalada really wants this feature, then please create a PR for this. In this case `wants` or `requisite` might still be better suited. I however think that there should not be inter service dependencies like that. Systems are just to different for such assumptions and adding dependencies is very easy and can be done in a centralized spot for all services where it is way easier to get a complete picture of all of them.
