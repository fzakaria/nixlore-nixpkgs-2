From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: support Apple Silicon on head/9.2.1
Date: Mon, 08 Nov 2021 22:39:31 +0000
Message-ID: <136049.c963639578@nixpkgs.nixlore.dev>
In-Reply-To: <136049@nixpkgs.nixlore.dev>
References: <136049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136049#issuecomment-963639578
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check `log(1)` for what's going on? Maybe we need to copy over some codesigning hacks.

I know what is going on. The `autoSignDarwinBinariesHook` from `ghc/8.10.7.nix` has not been applied to `ghc/9.2.1.nix`. Sent a PR here:  https://github.com/NixOS/nixpkgs/pull/145128

Currently, the situation with `pkgs/development/compilers/ghc/*.nix` is a little bit messy, because there is lots of copy-pasta going on and it would be very nice if things were abstracted into one common.nix file, but I guess noone has time to do this properly.
