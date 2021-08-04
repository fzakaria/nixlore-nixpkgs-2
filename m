From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Wed, 04 Aug 2021 10:51:40 +0000
Message-ID: <132543.c892560248@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-892560248
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thanks a lot! Very helpful!

After having a look at the apple sdk, there are no files (on the 10.12 version) named signpost.h
(I did `nix build .#darwin.apple_sdk.sdk.dev -L` and then `find` on the resulting directory)

briefly looking on the internet I found this from 2018
https://opensource.apple.com/source/kext_tools/kext_tools-528.230.1/signposts.h.auto.html

Perhaps this file was added to a later version of the sdk.
I think at this point 2 more things can be tried.
- try to patch source to just remove that include (without really knowing the consequences).
- test with a newer version of the sdk (11 is out, so rather than trying to update osx, it might be worth trying to update to the new os).
