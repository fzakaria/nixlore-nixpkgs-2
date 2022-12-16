From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Fri, 16 Dec 2022 13:27:53 +0000
Message-ID: <206242.c1354765658@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1354765658
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is going to sound weird, but does nix-shell -p libiconv properly set LIBRARY_PATH? (Not sure off the top of my head.)

No, but it does set two more other environment variables: `NIX_CFLAGS_COMPILE` and `NIX_LDFLAGS` which makes things work. I'm guessing that `NIX_LDFLAGS` is probably picked up by the ld wrapper. Interesting, so it looks like the nix3-shell isn't really a full replacement yet. Anyway, that's certainly a topic for a separate issue!

> The idiomatic method is to use per-project development environments by way of pkgs.mkShell ([manual](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-mkShell)), which will definitely specify the library where it's needed.

Thanks! I was trying to avoid that variant because I can't upstream Nix config for the project I'm working on, but I guess I can just keep a corresponding Nix expression outside the source tree.
