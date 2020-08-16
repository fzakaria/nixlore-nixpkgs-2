From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sun, 16 Aug 2020 11:04:45 +0000
Message-ID: <95222.c674512571@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674512571
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/95565 was merged, which should fix the `knot-resolver` tmpfiles not being applied.

Even on master, the permissions in the `kresd@` template unit differ with what's in the `tmpfiles` file. `tmpfiles` will be applied once on boot, and on each system activation, whereas systemd will apply `*DirectoryMode` when starting the service, too (thus shadowing the tmpfiles).

@vcunat I think we can use only the per-unit directives here. I sent a patch to upstream at knot-resolver@labs.nic.cz - not sure how to exacty send contributions there. Also opened https://gitlab.nic.cz/knot/knot-resolver/-/issues/596.
