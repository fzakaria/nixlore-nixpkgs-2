From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Sat, 21 Sep 2024 01:45:09 +0000
Message-ID: <107342.c2364867383@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-2364867383
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, all attempts to extend the ensureDatabase options have led to scenarios where a user's configuration.nix could very easily not match the reality of what the database actually looks like.

That's true. However, we also notice that many database operation libraries in different programming languages provide similar ensure* operations, and they have not removed these operations just because of this difficulty.

> If you provision a database for matrix-synapse with the ensureDatabases option, I believe the collation or encoding will be incorrect

This is the same issue as above, and it won't be a problem as long as we don't consider extending the `ensureDatabases` option to be a difficult task.

In fact, we already have a PR: https://github.com/NixOS/nixpkgs/pull/339977

> Separate the execution of the SQL in the activationScripts option from the postgresql/mysql systemd service so that a full restart of postgresql/mysql is not required every time someone alters activationScripts - which is a significant advantage over simply tacking more snippets onto the .postStart of the database systemd units

Very good idea! But in fact, I think it's just an implementation issue, and it has nothing to do with how the options are designed. We can definitely do this on the existing options.

> We delve deeper and deeper into the rabbit hole of managing state, which we shouldn't do. Hence, we end up in a position where configuration.nix no longer reflects the state of your system.

Ensuring state consistency declaratively is indeed challenging, but this does not mean there are no simplified ways to handle it. In fact, by looking at various database libraries across different languages, we can find many approaches rather than a binary choice. For example, we can assert that the current state of the library (if it already exists) is consistent with the declared options. If not, we can throw an error and refuse to start, prompting the user to manually adjust the relevant options. This sacrifices some availability during upgrades to enhance data consistency. Which I think will be a good balance.
