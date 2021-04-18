From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustracer` fails to build on unstable
Date: Sun, 18 Apr 2021 20:00:55 +0000
Message-ID: <119155.c822051700@nixpkgs.nixlore.dev>
In-Reply-To: <119155@nixpkgs.nixlore.dev>
References: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155#issuecomment-822051700
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was exactly it, thank you.

Unfortunately, the same errors occur with the most recent version of racer. Looking at [this issue](https://github.com/racer-rust/racer/issues/1141) on the racer repo, we actually need a more recent version of rustc in order to resolve this.

It's not clear to me how to configure the version of rustc being used to compile racer. The [rust directory](https://github.com/NixOS/nixpkgs/tree/nixpkgs-unstable/pkgs/development/compilers/rust) contains `1_45.nix` and `1_51.nix`, which both call `default.nix`, which in turn calls `rustc.nix`, which defines `pname = "rustc"` for both versions of the package. If I add a `1_53.nix`, will that get picked up somehow?
