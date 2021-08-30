From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Mon, 30 Aug 2021 17:28:26 +0000
Message-ID: <133455.c908535655@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-908535655
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `NIX_PATH` is probably not set correctly then, but that's a separate issue.
Can you try to add something like `( pkgs.haskellPackages.ghcWithPackages (ps: with ps; [ xmonad xmonad-contrib ]) )` to your `environment.systemPackages` list and see if that allows you to use "modMask + Q" (after rebuilding your config, and restarting your system)?
