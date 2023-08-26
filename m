From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sat, 26 Aug 2023 17:01:58 +0000
Message-ID: <251626.c1694410691@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694410691
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks!

I don't think you need an extra file for this. Just add the symlink in our configuration-nix.nix also I suggest activating enableSeparateBinOutput in the same override instead of using justStaticExecutables. then in all-packages you can simply use haskellPackages.shellify.bin this way we only build the package in nixpkgs once.

Can you maybe also add a comment why the nix-shellify symlink exists?
