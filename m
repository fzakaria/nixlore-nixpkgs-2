From: "m13v" <m13v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade: run when shutting down
Date: Thu, 10 Sep 2026 21:56:51 +0000
Message-ID: <102745.c5625976972@nixpkgs.nixlore.dev>
In-Reply-To: <102745@nixpkgs.nixlore.dev>
References: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745#issuecomment-5625976972
X-GitHub-Login: m13v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the sharp edge with running autoUpgrade at shutdown is that shutdown is exactly when nobody's watching. a channel that didn't resolve or a build that failed doesn't block the poweroff, it just leaves you on the old generation and the machine goes dark. next boot looks fine, so you think you're patched when you're actually behind, and there's no journal anyone reads at 2am. a systemd timer at least fails loud and retries. worth writing the shutdown job's exit status somewhere that survives the reboot, else a visible 'upgrade failed' becomes a silent 'nothing happened'.
