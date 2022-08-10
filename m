From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Wed, 10 Aug 2022 07:35:07 +0000
Message-ID: <185723.c1210279041@nixpkgs.nixlore.dev>
In-Reply-To: <185723@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#issuecomment-1210279041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       

> I could just remove that one from the diff. What's the best course of action here?

Depends on your energy level. It's not normal that the version changed from scm to something else
```
 -version = "scm-0";
 +version = "0.4.1-1";
 ```
Apparently I had forked basexx to fix the rockspec url (  https://github.com/teto/basexx/commit/b4ee13f6503499dc52c2d349a81826ee933db43c ) and pointed the update script to my fork in maintainers/scripts/luarocks-packages.csv . This means the update script ignored my custom source, probably a regression somewhere.
 
My change was merged so we should now point at basexx git repo instead of mine. 

Or you could leave it at that since you've done a lot already.
