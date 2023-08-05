From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sat, 05 Aug 2023 23:06:30 +0000
Message-ID: <247328.c1666634336@nixpkgs.nixlore.dev>
In-Reply-To: <247328@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#issuecomment-1666634336
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need to work a little more on your PR. Currently, when I try to run this, I get an error, that tmux isn't found. If I hadn't installed ssh on my system I would get the same error. You need to edit your derivation such that calls to tmux get replaced by absolute paths to the tmux binary in the nix store. The same needs to be done for ssh. You should be able to use the substituteInPlace function for that.
You _should_ also add `meta.mainProgram` as `lib.getExe` will no longer assume the package name to be the name of the main program.
Also, in order to be able to use the added program properly, you should also include it in `all-packages.nix`.
Read the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable) for more information.
