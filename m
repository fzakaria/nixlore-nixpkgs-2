From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: fix PDF manpage building with -Tpdf/gropdf
Date: Sun, 29 Nov 2020 16:29:13 +0000
Message-ID: <101866.c735420095@nixpkgs.nixlore.dev>
In-Reply-To: <101866@nixpkgs.nixlore.dev>
References: <101866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101866#issuecomment-735420095
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing, from the error message, that you're building directly from groff's git repo and not a groff release tarball. That won't work in general; tarballs are not necessarily the same as what's in git. (For example, you might need to run autoreconf -i to generate some additional files when building from git; there's autoreconfHook in Nixpkgs which automates this if you add it to buildInputs.)

Anyway, that seems unrelated to this issue.
