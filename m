From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Sat, 07 Nov 2020 16:26:57 +0000
Message-ID: <101976.c723465593@nixpkgs.nixlore.dev>
In-Reply-To: <101976@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#issuecomment-723465593
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TMPDIR _should_ be set correctly by `mkDerivation` whether it's sandboxed or not (to `/tmp` or `/build`), if I understood it correctly. 

Besides that, both machines I tested it on were in sandbox mode and in `/nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/bin/autoreconf` at L188,L189 there's the same issue with backticks present but no `/tmp` being used. 

Definitely seems to me like Perl is trying to call `/bin/sh -c` but fails because it's missing, which is odd since I feel like that should break way more. 

Either way, I included bash in that last push. Can you give it a shot and see if it builds on your machine now?
