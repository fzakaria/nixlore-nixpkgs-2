From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qutebrowser: 2.5.4 -> 3.0.0"
Date: Sun, 27 Aug 2023 07:25:19 +0000
Message-ID: <251660.c1694593582@nixpkgs.nixlore.dev>
In-Reply-To: <251660@nixpkgs.nixlore.dev>
References: <251660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251660#issuecomment-1694593582
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just woken up to this: as samueldr said, you should at least give some time to reply before merging something like this.

Upstream now defaults to Qt6 and Qt5 is barely useful because the web engine is so outdated most websites refuse to work. Reverting the update is *not* ok in this case. 
If Qt6 has less supported platforms than aarch64 and x86_64, that's another issue and does not directly concern me, a maintainer of qutebrowser.

The top-level `qutebrowser` package should default to Qt6, if you care about preserving the old backend you should copy the old expression and define a `qutebrowser-qt5` variant. Also, please, do not generalise the expression to handle both, because that makes maintaining the package so much more difficult.
