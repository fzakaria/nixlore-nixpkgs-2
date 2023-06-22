From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gtk3_3.24.37_=E2=86=92_3.24.38?=
Date: Thu, 22 Jun 2023 20:32:38 +0000
Message-ID: <237452.c1603278155@nixpkgs.nixlore.dev>
In-Reply-To: <237452@nixpkgs.nixlore.dev>
References: <237452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237452#issuecomment-1603278155
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 I can't comment on the Darwin situation either (similarly no HW). As for the other specific patch, that was the commit I had originally pegged as the fix that I wanted (to fix my GTK3 apps from crashing on startup with the Wayfire compositor). So yes, I would find that patch alone (for me) to be an acceptable fix* [when backported to 23.05].

*Cherrypicking this fix out (vs the 3.24.48 bump) actually works better for me as I run [gtk3-classic](https://github.com/lah7/gtk3-classic) grafted (`system.replaceRuntimeDependencies`) onto the relevant gtk3 apps and the bump to 3.24.38 also included a glib schema change (which meant I had to hack that in to keep grafting instead rebuilding).
