From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 13 Jan 2023 16:04:54 +0000
Message-ID: <157862.c1382060984@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1382060984
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix develop -i .#qgis.passthru.unwrapped

I'm not sure that this will ever work with sandbox enabled. Before even anything about tests failing, with sandbox enabled I get `ld: warning: directory not found for option '-F/Library/Frameworks'` failures in the build. My post-fixup changes end up relinking all the dylibs around so that they're linked based on the symbolic links that get generated in the end, but it seems like keeping the build that pure might be a version 2.0 kind of task for this derivation.
