From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Thu, 13 Jul 2023 07:18:14 +0000
Message-ID: <243131.c1633699515@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#issuecomment-1633699515
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed, realized that there's `licenses.lgpl3Plus` too, which is the correct license. `license.lgpl3` was closer than the previously set `license.gpl3`, but the Plus part is important.

On another note, if it makes reviews and/or acceptance easier, I can split the pull request into multiple commits:
- One updating  to 2.1.0 (and fixing the license)
- Another cleaning things up (removing `preBuild` and enabling parallel builds)
- And a final one adding optional wolfSSL and GnuTLS support

FWIW, while the library itself can be compiled with an OpenSSL or LibreSSL TLS backend, those are not at feature parity with wolfSSL and GnuTLS, which is why I did not add them as optionals.
