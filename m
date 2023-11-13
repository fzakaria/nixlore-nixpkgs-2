From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Mon, 13 Nov 2023 17:20:20 +0000
Message-ID: <206467.c1808627654@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1808627654
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience at work, state management is hard. That Nix has a hard time dealing with it does not mean in the slightest that Nix is not good. With that out of the way, here are a few interesting state migration examples and principles I read about and rediscovered at work:

- To automatically migrate (and downgrade) a database, you need an up (and down) script that transitions the database to the new (or to the old) script. Taking Gitea example above, it seems they don’t provide a down script. If they don’t, there’s nothing we at Nix can do there. Also, applying a script can take a while and render your system useless while the migration happens, if not done correctly.
- You can backup before each migration. This could help with the down script missing. But it’s sometimes not doable. Restoring the db could be a very costly operation that requires a lot of downtime. It shouldn’t, but if you’re talking about Tbs of data, then everything takes time. Also you lose any changes done by users when you restore backups.
- We rarely update software and database state at the same time. Let’s take a concrete example which updates a database column type. We usually do it like so:
  1. Add a new column with the new type with NULL data in it.
  2. Update software to use new column and fallback to previous column if the value is NULL.
  3. Run a background script copying data from the old column to the new one, transforming the data as required.
  4. Make sure everything runs fine with the new column with a canary, smoke tests, etc.
  5. Update code to only use new column.
  6. Drop column from table.
  Each step should be tested extensively too. Each step becomes more complicated if you have multiple nodes in your cluster, sharding, AZ replication, a lot of data.

I’m sure I’m forgetting a lot here as I’m writing from memory. But I want to convey that IME database updates are rarely free and snappy and easy. Im not sure how all these steps can happen in one deploy command. Nor how Nix can solve this problem space.

The main issue IMO is Nix automatically produces a diff of old state to new state which works great to deploy new stateless binaries. But to deploy stateful stuff, we should be able to let the user override the internal automatic diffing and describe how the migration should happen, in multiple discrete steps.

Also, it doesn’t help that when you update to a new nixpkgs commit, you update everything at once. It would be nice to be able to update to a new nixpkgs commit but be able to apply changes with other strategies than « all at once », like one binary at a time.

Another tangential comment, which is in no way a criticism, is we should invest more in our observability tooling. Most of the big open source projects I host do not provide a good story there. We should embrace extensive tracing and metrics on top structured logging. This would help tremendously IMO.
