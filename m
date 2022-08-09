From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uade & bencodetools: renames, tests & bumps
Date: Tue, 09 Aug 2022 12:38:37 +0000
Message-ID: <184036.c1209328372@nixpkgs.nixlore.dev>
In-Reply-To: <184036@nixpkgs.nixlore.dev>
References: <184036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184036#issuecomment-1209328372
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not accustomed to the tool and implications of what the patch is doing

The gist is that the library has its final path set as its "please look for me here" name, the test binary uses that name when it links against it and running the test causes a library lookup error because the library hasn't been installed yet.

I've moved the tests from the `checkPhase` to the `installCheckPhase` like [some](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/libraries/libconfuse/default.nix#L24-L26) [other](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/libraries/givaro/default.nix#L32-L36) [packages](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/libraries/libcommuni/default.nix#L32-L36) that need to deal with this Darwin peculiarity, I hope that's better.
