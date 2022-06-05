From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Sun, 05 Jun 2022 18:00:54 +0000
Message-ID: <175306.c1146857377@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1146857377
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui, if you don't mind my query, I was just wondering if you were actually able to build qtwebengine all the way to the end with this fix? I assume you were, but then I cannot seem to. Strangely the build is canceled apparently by the receiving of SIGTERM very late in the build (only a few thousand objects to go). It's rather annoying, and even more perplexingly, if I just cd into the failed build and call the build command, it finishes no problem outside of the sandbox.

Just curious if you saw this error at any point:
```
  g++: fatal error: Terminated signal terminated program cc1plus
```
Which happens at this point in the build:
```
  [25430/29280] CXX obj/content/browser/browser/page_handler.o
```

I double checked my nix.conf and I don't have any timeouts configured so I'm really confused how it ended up receiving a signal out of nowhere? I reproduced this 3 times, which took basically all day yesterday and it always fails at this exact same step :face_exhaling:
