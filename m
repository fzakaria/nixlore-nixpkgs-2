From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Thu, 31 Dec 2020 18:54:19 +0000
Message-ID: <107242.c753026607@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-753026607
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rldp: I bisected this crash down to
```
5c6ed7b233d6936da2f80e35a2b8091c03c7967a is the first bad commit
commit 5c6ed7b233d6936da2f80e35a2b8091c03c7967a
Author: Rouven Czerwinski <rouven@czerwinskis.de>
Date:   Wed Dec 16 16:44:02 2020 +0100

    gtk3: 3.24.23 -> 3.24.24
    
    Remove an old patch. Includes support for upstream primary selection
    protocol, fixing primary selection for sway on the master branch.

 pkgs/development/libraries/gtk/3.x.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)
```
Perhaps the package needs to be updated to support the newer version of gtk3?
