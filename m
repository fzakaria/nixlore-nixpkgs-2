From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Fri, 16 Dec 2022 14:26:40 +0000
Message-ID: <206242.c1354935521@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1354935521
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So this is going to sound weird, but does nix-shell -p libiconv properly set LIBRARY_PATH? (Not sure off the top of my head.)
> 
> No, but it does set two more other environment variables: `NIX_CFLAGS_COMPILE` and `NIX_LDFLAGS` which makes things work. I'm guessing that `NIX_LDFLAGS` is probably picked up by the ld wrapper.

Correct, yup.

> Interesting, so it looks like the nix3-shell isn't really a full replacement yet. Anyway, that's certainly a topic for a separate issue!

Yeah, they use completely different methods of adding dependencies to the shell. Feel free to file an issue at https://github.com/NixOS/nix if you'd like, even if just for clarification of why the behavior is different/if it's intentional or not :)
