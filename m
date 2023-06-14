From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Wed, 14 Jun 2023 01:22:37 +0000
Message-ID: <237544.c1590292575@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1590292575
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to come back to this with a fresh look.

- "requires" doesn't prevent a failure of gitea if postgres takes time to restart.
- the "requires" behavior is what is expected if the database is running locally. (you can't have gitea running without postgres, and so stopping gitea when postgres stops makes sense).
- The requires is problematic if the db is not running on the same machine.
- We don't have a way to prevent gitea crashing if postgres takes time to start. (adding a sleep timer to the preExecStart doesn't solve all the use cases).

Based on this I would personally add it behind an optional flag.
I'll be happy to test again on the next postgres release.
Personally, I'm happy with whatever solution we go with.
