From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 19:37:06 +0000
Message-ID: <130857.c898950238@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#issuecomment-898950238
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also issues with [file permissions](https://neo4j.com/docs/operations-manual/current/configuration/file-locations/#file-locations-permissions). `neo4j` needs write access to a few of the directories installed to, the read-only, `/nix/store/` causing it to fail to run. The only work around I've managed is to either place them in `/var/lib/neo4j` (but that requires manually creating the directory since nix doesn't have permission to write to `/var` at install time) or hardcode my home directory into the conf file. I've asked in a few places but can't find a good solution. I'll create an issue for it but want to point out that `neo4j` still won't run as is.
