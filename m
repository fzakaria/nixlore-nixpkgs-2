From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create an environment with clang, libc++ with support of clangd
Date: Tue, 14 Jul 2020 10:22:49 +0000
Message-ID: <92739.c658100769@nixpkgs.nixlore.dev>
In-Reply-To: <92739@nixpkgs.nixlore.dev>
References: <92739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92739#issuecomment-658100769
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be obvious but just to check since I've been bitten by it myself recently - did you symlink / copy `compile_commands.json` into the root of your project (unless your `main.cpp` is in the the `build` folder..)? From `clangd` documentation:

> Clangd will look in the parent directories of the files you edit looking for it.

After I've done this `clangd` worked for me without needing any further changes although it was on a simple C/meson project on Linux/NixOS.
