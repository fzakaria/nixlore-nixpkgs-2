From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: use gcc 9 patch of mcfgthread.patch to fix MinGW build
Date: Thu, 31 Dec 2020 05:10:42 +0000
Message-ID: <107918.c752846272@nixpkgs.nixlore.dev>
In-Reply-To: <107918@nixpkgs.nixlore.dev>
References: <107918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107918#issuecomment-752846272
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I'm decently ambivalent, if we remove that file they will certainly drift out of sync. Also, I think we can go back to using `-${majorVersion}` now that we found it?

They drift out of sync anyway since the sha256 is cached in cache.nixos.org. You have to update both URL & sha256 to change the contents. Since Nix looks up the cache first, it's bad practice to concat paths in this way, since it's providing more confusion than abstraction.
