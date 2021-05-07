From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Fri, 07 May 2021 15:17:26 +0000
Message-ID: <122023.c834512034@nixpkgs.nixlore.dev>
In-Reply-To: <122023@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#issuecomment-834512034
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's thrown by `hackage2nix`:

    hackage2nix: /home/user/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix: commitBuffer: invalid argument (invalid character)

(I added `export LC_ALL=C.UTF-8` just before the `hackage2nix` line to "fix" the issue.)

By the way, I just noticed that `LC_ALL` is not set at all before my `export` line. It however is set on my local machine, so I guess this is a nix-shell thing.
