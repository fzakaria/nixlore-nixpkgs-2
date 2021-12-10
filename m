From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: improve docs on how to upgrade
Date: Fri, 10 Dec 2021 11:44:01 +0000
Message-ID: <149013.c990902224@nixpkgs.nixlore.dev>
In-Reply-To: <149013@nixpkgs.nixlore.dev>
References: <149013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149013#issuecomment-990902224
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you maybe make explicit in which directory to run the two scripts at the end?

Good idea, will do! :) 

> I really wished we could make this still easier to deploy for users. e.g. have a pkg.postgres_12_to_13_migration to install? We can probably auto-generate those from the versions of the available postgres packages?

Considering that this is a highly imperative step that can cause a lot of problems if done wrong, I'd like administrators to actually think twice about it before doing that.

Also, there's way too much stuff someone has to take care of on their own:

* stopping - if needed - services writing to the database
* which datadir to use (you can still override `services.postgresql.dataDir`)

All in all, I think we'd have to assume too much when implementing that.
