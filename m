From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: nuked references to GHC causes hlint plugin to fail
Date: Thu, 17 Dec 2020 20:41:34 +0000
Message-ID: <107098.c747689767@nixpkgs.nixlore.dev>
In-Reply-To: <107098@nixpkgs.nixlore.dev>
References: <107098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107098#issuecomment-747689767
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, interesting. The hlint plugin works for me despite of the nuked references. But not sure if I've tried the other package you mentioned.

The problem is, that haskell-language-server per default pulls in 4 hls packages and therefore would pull in 4 ghc dependencies.
That means installing pkgs.haskell-language-server would have a closure size of around 4 GBs ...

So nothing would break explicitely, but I expect people would be annoyed. Finding a fix for this issue would be great!
