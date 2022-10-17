From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libadwaita is unsupported on Darwin
Date: Mon, 17 Oct 2022 19:12:08 +0000
Message-ID: <196445.c1281348586@nixpkgs.nixlore.dev>
In-Reply-To: <196445@nixpkgs.nixlore.dev>
References: <196445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196445#issuecomment-1281348586
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found `vte` is also having this issue and this overlay fixes both:
```nix
{
  libadwaita = pkgs.libadwaita.overrideAttrs (old: {
    doCheck = pkgs.stdenv.isLinux;
    buildInputs = old.buildInputs ++ pkgs.lib.optionals pkgs.stdenv.isDarwin (with pkgs.darwin.apple_sdk.frameworks; [
      AppKit Foundation
    ]);
    meta.platforms = pkgs.lib.platforms.unix;
  });

  vte = pkgs.vte.overrideAttrs (old: {
    mesonFlags = old.mesonFlags ++ [ "-D_b_symbolic_functions=false" ];
    meta.broken = false;
  });
}
 ```
