From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops / python2.7-cffi fails to build on unstable
Date: Mon, 11 Jan 2021 12:57:37 +0000
Message-ID: <108964.c757935121@nixpkgs.nixlore.dev>
In-Reply-To: <108964@nixpkgs.nixlore.dev>
References: <108964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108964#issuecomment-757935121
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the `glibc` build made me doubt about what needs to be changed. The build explicitly notes that `libgcc_s.so` is a linker script and Debian handles it in exactly the same way.

https://github.com/NixOS/nixpkgs/blob/187af93c1972b7c1930bc48a91c42a22ecba86ec/pkgs/development/libraries/glibc/default.nix#L76-L77

So this looks like this needs to be fixed in Python-2.7, which is EOL :pensive:

CC @FRidh
