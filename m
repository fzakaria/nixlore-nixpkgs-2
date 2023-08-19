From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] texlive: fix tlmgr, tlshell, licenses
Date: Sat, 19 Aug 2023 07:48:24 +0000
Message-ID: <247798.r1585607518@nixpkgs.nixlore.dev>
In-Reply-To: <247798@nixpkgs.nixlore.dev>
References: <247798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247798#pullrequestreview-1585607518
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

The artiistic1 and gpl1Only licenses appear to have been (incorrectly) pulled in by biber:
```
nix-repl> :p biber.meta.license
[ { deprecated = false; free = true; fullName = "Artistic License 1.0"; redistributable = true; shortName = "artistic1"; spdxId = "Artistic-1.0"; url = "https://spdx.org/licenses/Artistic-1.0.html"; } { deprecated = false; free = true; fullName = "GNU General Public License v1.0 or later"; redistributable = true; shortName = "gpl1Plus"; spdxId = "GPL-1.0-or-later"; url = "https://spdx.org/licenses/GPL-1.0-or-later.html"; } ]
```
As far as I can tell, the [correct license](https://github.com/plk/biber/blob/dev/LICENSE) is Artistic2 as indicated in tlpdb.

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>
