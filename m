From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix cross-compilation
Date: Mon, 28 Sep 2020 17:38:33 +0000
Message-ID: <98818.c700180605@nixpkgs.nixlore.dev>
In-Reply-To: <98818@nixpkgs.nixlore.dev>
References: <98818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98818#issuecomment-700180605
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I just realized that the machine I was testing this on had binfmt_misc configured, and part of the libical's glib build process compiles an executable that generates code during the build. The build fails on machines that cannot execute host arch binaries.

I'm looking into fixing this upstream, or alternatively we could disable glib support when cross-compiling as well.
