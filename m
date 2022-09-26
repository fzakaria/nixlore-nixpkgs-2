From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapsync: 1.727 -> 2.200
Date: Mon, 26 Sep 2022 18:06:05 +0000
Message-ID: <190558.c1258418001@nixpkgs.nixlore.dev>
In-Reply-To: <190558@nixpkgs.nixlore.dev>
References: <190558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190558#issuecomment-1258418001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so `PARPacker` fails to run on x86_64-linux (hence the ofborg error). I managed to fix that by adding `-O0`, i.e. disabling all of gcc's optimizations. This is a strong indicator for undefined behavior in this package's C code and thus I'm strongly against adding this as-is.
