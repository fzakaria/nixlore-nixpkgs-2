From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] gitlab: 13.0.14 -> 13.6.0
Date: Sat, 28 Nov 2020 23:09:35 +0000
Message-ID: <104587.c735302587@nixpkgs.nixlore.dev>
In-Reply-To: <104587@nixpkgs.nixlore.dev>
References: <104587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-735302587
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to running into the gitaly issue requiring git >= 2.29, I also ran into another issue when upgrading nixos 20.09.

If your system.stateVersion is < 20.03, then your gitlab install may be using postgres_9_6 (even if, like me, you had never explicitly enabled postgresql or chosen any specific version).  Gitlab 13.0.x works with postgres 9, but 13.6.x seems to require at least postgresql 11.  Thus, after upgrading, gitlab 13.6 fails to run one of its version upgrade scripts and fails to start.

The only remedy is to upgrade postgres from 9 to >= 11 using the upgrade instructions here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading and then manually set `services.postgres.package` to >= postgresql_11.

Ideally nothing like this would ever be required when upgrading *within* a stable channel, but if that's not possible, at least an assert that the postgresql version is >= 11 in the nixos module would have saved me from an unpleasant surprise.
