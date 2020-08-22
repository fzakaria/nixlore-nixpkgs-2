From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mirage doesn't start in plasma DE - incompatible Qt version
Date: Sat, 22 Aug 2020 06:17:11 +0000
Message-ID: <95887.c678601872@nixpkgs.nixlore.dev>
In-Reply-To: <95887@nixpkgs.nixlore.dev>
References: <95887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95887#issuecomment-678601872
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm now suprised this issue doesn't show up for more qt packages.

As far as I can tell, mirage is correctly wrapped, but the wrapper script doesn't overwrite `QT_PLUGIN_PATH`, it prepends to it (thus it prepends to the one inherited from plasma). That means it ends up with both versions included. It runs successfully with `QT_PLUGIN_PATH= mirage`.
