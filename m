From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Sat, 17 Oct 2020 18:53:28 +0000
Message-ID: <94454.c711064554@nixpkgs.nixlore.dev>
In-Reply-To: <94454@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#issuecomment-711064554
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stop "punishing" long time NixOS users (stateVersion 17.09 or below) by setting their dataDir to /var/db/postgresql even though it is their first time installing postgresql

But it punishes users who *were* using PostgreSQL, since their PostgresSQL breaks after upgrading to 20.09. (This happened on hydra.nixos.org.) The whole point of `stateVersion` is to prevent that kind of breakage from happening...
