From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Tue, 07 Feb 2023 14:18:39 +0000
Message-ID: <208615.c1420850938@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1420850938
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you have quite a few other issues in your default.nix, here is how I would rewrite it.
``` nix
{ pkgs ?  (import <nixpkgs> {}), ... }:
pkgs.stdenv.mkDerivation {
  name = "my-derivation";
  src = ./.;
  dontUnpack = true;
  installPhase = ''
    cp -r $src $out
    ls -Rl $out
  '';
}
```
I feel like your buildPhase is better suited in the installPhase. A script does not need to 'build' anything, as such, it only needs to be 'installed' in the correct location. You also don't need to specify ```dontBuild``` then, as mkDerivation will detect that no makefiles are present and, as such, will do nothing.
