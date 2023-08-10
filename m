From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Thu, 10 Aug 2023 05:47:04 +0000
Message-ID: <243390.c1672591451@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1672591451
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree.

> * It would increase evaluation time, which is already [too slow](https://github.com/NixOS/nixpkgs/issues/57477)

It's a eval-time and build-time trade off. And trivial jobs like serializing Nix attrsets into TOML should be cheaper to be done in Nix interpreter, instead of building another derivation, with Nix's JSON serializing, heavy sandboxing, and conversion.

> * It requires a bunch of Nix code, with tests and documentation, all of which aren't very good to do in Nix

True. If you think docs are not enough, I can fix it, and maybe mention it in nixpkgs manual also.

> * It requires maintenance, which Nixpkgs is generally fairly poor at

TOML is currently stable since v1, and we will not add new datatypes into Nix. So I don't think there is much to maintain.

> If the build-time closure of the `generate` functions in `pkgs.formats` is too large, we can always switch it out with a conversion tool that has a smaller footprint, it's really quite flexible.

The main issue is that it is a derivation, a second class object. They are opaque and hard to read (IFD), costly to update (sandboxing), especially when offline. If you have no network access, and the serializer is GC-ed (build-time dependency only), you are doomed to keep your current settings forever. This can be catastrophic when the module itself is essential for the network access, like VPN services.
