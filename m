From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Mon, 26 Apr 2021 22:52:01 +0000
Message-ID: <118781.c827191522@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-827191522
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drodriguez I don't think we should be adding exceptions for individual cmake files. If you want a version of cmake that is more free to reach into the impure paths, you can always build one with an override like
```nix
cmake.overrideAttrs (old: {
  preConfigure = builtins.replaceStrings [ "fixCmakeFiles ." ] [ "" ] (old.preConfigure or "");
})
```
