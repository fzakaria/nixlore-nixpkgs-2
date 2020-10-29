From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Thu, 29 Oct 2020 09:40:48 +0000
Message-ID: <101978.c718554131@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718554131
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, there should be nothing in this PR that relates to whether uget's configure script can find `/bin/sh` in any way, so I'm unsure how to go about fixing this. Any hints would be appreciated.

FWIW, uget builds fine for me with this PR, both on my Debian machine with Nix installed and on a NixOS 20.09 VM. @SuperSandro2000 can you check that you are able to build uget on the master branch without this PR?

Update: I have a fix for this in https://github.com/braunse/nixpkgs/tree/patch-configure-shebang-in-uget.
Since the fix (`patchShebangs .` in `preConfigure`) seems unrelated to aria2, I'm unsure whether I should add it to this PR, or open a fresh PR?
