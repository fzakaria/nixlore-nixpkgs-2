From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: clean up formatting
Date: Fri, 13 Nov 2026 19:59:33 +0000
Message-ID: <154068.c6863445475@nixpkgs.nixlore.dev>
In-Reply-To: <154068@nixpkgs.nixlore.dev>
References: <154068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154068#issuecomment-6863445475
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that sounds sensible. BIND’s working directory can contain persistent state, so `/var/lib/named` seems more appropriate than `/run/named`, and `StateDirectory` would handle its creation and ownership. We should retain `/run/named` for runtime files. I’d suggest a separate PR, with migration considerations for existing state and relative zone-file paths.
