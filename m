From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 09 Dec 2023 20:04:32 +0000
Message-ID: <237838.c1848662302@nixpkgs.nixlore.dev>
In-Reply-To: <237838@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#issuecomment-1848662302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> state file

Make that a directory so it can have an indirect gc root for the old pg server.

> We may want to make this behavior optional though because it's possibly also fair to prefer starting over freshly.

Wiping your data directory will have that effect.

------


Before doing anything else, maybe implement `services.postgresql.databaseDir` and add an assertion that `dataDir` is that, plus the version?
That way users can comply with the new requirements for directory layout without having to think worry about automatic stuff yet.
