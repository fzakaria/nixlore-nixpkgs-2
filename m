From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 09 May 2023 16:52:26 +0000
Message-ID: <229475.c1540530197@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1540530197
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to note that a missing `package-lock.json` in the source isn't necessarily a blocker for using `buildNpmPackage`.

The `package-lock.json` file can be generated and committed to `nixpkgs`. This is what I had to do to add `github-copilot-cli`: https://github.com/NixOS/nixpkgs/blob/1e237b7c3c0d544a0b1efacf22849a0ff261f7a6/pkgs/tools/misc/github-copilot-cli/default.nix#L14-L16

(There is precedent for this type of approach in `nixpkgs` with [Rust packages](https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo).)
