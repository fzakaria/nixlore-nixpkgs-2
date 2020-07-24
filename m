From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: fix on darwin
Date: Fri, 24 Jul 2020 21:22:00 +0000
Message-ID: <93769.c663739761@nixpkgs.nixlore.dev>
In-Reply-To: <93769@nixpkgs.nixlore.dev>
References: <93769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93769#issuecomment-663739761
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried writing `postPatch = "go mod edit -replace=github.com/go-piv/piv-go=github.com/rawkode/piv-go@80327675dc86ebe3c494f9cd6fe5dee3eec5bf4c"`, which should work, but the go binary gets confused about where to put cache stuff, and the go-modules derivation didn't inherit the patch.  There really ought to be a nicer way of inserting `replace` directives in `buildGoModule` than writing a patch file for go.mod 😞
