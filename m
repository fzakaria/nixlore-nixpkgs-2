From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell failing to parse nix that nix repl doesn't fail
Date: Tue, 03 Aug 2021 03:43:22 +0000
Message-ID: <132484.c891496182@nixpkgs.nixlore.dev>
In-Reply-To: <132484@nixpkgs.nixlore.dev>
References: <132484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132484#issuecomment-891496182
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p foo` is roughly equivalent to `with import <nixpkgs> {}; runCommand { buildInputs = [ foo ]; }`
https://github.com/NixOS/nix/blob/47e96bb533f8cacc171bec9b688b134de31a48a9/src/nix-build/nix-build.cc#L272-L275

There is also a feature of stdenv where standalone files in `buildInputs` are interpreted as shell hooks, so in your case you are making it parse shell.nix with bash.
