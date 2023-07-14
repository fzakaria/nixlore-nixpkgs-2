From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Fri, 14 Jul 2023 16:15:50 +0000
Message-ID: <241386.c1636081333@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#issuecomment-1636081333
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I have incorporated all of the feedback on the initial version of the PR.

All of the xontribs are moved to `pkgs.xonsh.xontribs.*`.
You can build a custom xonsh with a set of xontribs by using `pkgs.xonsh.withXontribs (x: [ x.xontrib-vox x.xontrib-bashisms])` and similar.
The unwrapped Xonsh package now lives in shells/xonsh/unwrapped.nix

Anyone using the plain `pkgs.xonsh` derivation should not be interrupted, and should still have the functionality of `vox` included. Prior to 0.14.0 vox was included in core Xonsh.
