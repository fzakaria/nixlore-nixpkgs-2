From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell aarch64 packages are now failing on unstable
Date: Thu, 04 Mar 2021 18:43:49 +0000
Message-ID: <115117.c790842077@nixpkgs.nixlore.dev>
In-Reply-To: <115117@nixpkgs.nixlore.dev>
References: <115117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115117#issuecomment-790842077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc8104 has [always](https://github.com/NixOS/nixpkgs/blame/2a1bda47f7a3365daa6c73dd86d1d28c02f526db/pkgs/development/compilers/ghc/8.10.4.nix#L256) had a 24 hour timeout.

This seems to be a hydra bug. Some ideas:
 - Maybe it's because hydra tried to build ghc from https://hydra.nixos.org/build/138142449, where it is not an attribute (with meta) but a mere dependency of a derivation (therefore without meta?)
 - It's in cross-trunk, which means it probably didn't encounter the meta.timeout attribute, as it's not directly in an attribute of the release file there.

I've restarted it from [here in trunk](https://hydra.nixos.org/build/138150118), hoping that it picks up the extended timeout that way.
