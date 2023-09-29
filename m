From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clisp on x86_64-darwin in preConfigure
Date: Fri, 29 Sep 2023 17:20:29 +0000
Message-ID: <258050.c1741246529@nixpkgs.nixlore.dev>
In-Reply-To: <258050@nixpkgs.nixlore.dev>
References: <258050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258050#issuecomment-1741246529
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been taking a look at this and I think there are two problems:

1. the configure phase is failing early in nix build, but not when you run it yourself manually (try `nix develop github:nixos/nixpkgs/nixpkgs-unstable#clisp && unpackPhase && cd source && patchPhase && configurePhase && buildPhase`--it will get much further than a standard `nix build ...#clisp`). I'm not sure what the problem is here.
2. Once you get past configure, actual build of clisp is still broken with all the currently enabled flags on x86_64-darwin.

I have a fix for issue 1, which is cosmetic, but at least it makes the build in nixpkgs "fail consistently". :)
