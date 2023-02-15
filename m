From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: make /nonexistent the default lib dir (fix #214724)
Date: Wed, 15 Feb 2023 17:34:52 +0000
Message-ID: <214934.c1431750154@nixpkgs.nixlore.dev>
In-Reply-To: <214934@nixpkgs.nixlore.dev>
References: <214934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214934#issuecomment-1431750154
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I get it. MODSDIR controls two different things, so with this change applied modules are installed in `/nix/store/…/nonexistent/`, but the lookup code hardcodes `lib`. I guess I'll revert the change for now, and I'll suggest a more robust path test upstream (out of my head, look for `$MODSDIR/amc-gui.pl` instead of just `$MODS_DIR`
