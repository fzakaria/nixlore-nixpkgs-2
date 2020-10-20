From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Tue, 20 Oct 2020 15:42:32 +0000
Message-ID: <101139.c712945625@nixpkgs.nixlore.dev>
In-Reply-To: <101139@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#issuecomment-712945625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically my effort to select the attributes from the right `lib.*` attrsets can't be checked by the scope checking.

Those inherits should be good now. If anyone is concerned if ofborg and me missed one, we could `inherit` from a single attrset per file like `inherit (lib // lib.trivial // ...) isFloat ...;` but that pattern smells a bit of tech debt. So I suggest using the current approach. I'll happily fix a wrong inherit if it comes up.
