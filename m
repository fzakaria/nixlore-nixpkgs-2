From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: 'i686-linux' with features {} is required [...] but I am a 'x86_64-linux'
Date: Tue, 19 Jan 2021 06:24:43 +0000
Message-ID: <109661.c762629438@nixpkgs.nixlore.dev>
In-Reply-To: <109661@nixpkgs.nixlore.dev>
References: <109661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109661#issuecomment-762629438
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad. It was something on my side.

Just in case someone search on google, it was related to something in:

```nix
let
 qemu-aarch64-static = pkgs.stdenv.mkDerivation {
   name = "qemu-aarch64-static";

   src = builtins.fetchurl {
     url = "https://github.com/multiarch/qemu-user-static/releases/download/v5.2.0-2/qemu-aarch64-static";
     sha256 = "0v1c8nchf5s7db11spixp2gsp94018ig7nz2ha1f4bngr0bgbk92";
   };

   dontUnpack = true;
   installPhase = "install -D -m 0755 $src $out/bin/qemu-aarch64-static";
 };
in
{
# [...]

  boot.binfmt.registrations.aarch64 = {
   interpreter = "${qemu-aarch64-static}/bin/qemu-aarch64-static";
   magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\xb7\x00'';
   mask = ''\xff\xff\xff\xff\xff\xff\xff\x00\xff\xff\xff\xff\xff\xff\x00\xff\xfe\xff\xff\xff'';
  };
  nix.extraOptions = ''
    extra-platforms = aarch64-linux
  '';
  nix.sandboxPaths = [ "/run/binfmt/aarch64=${qemu-aarch64-static}/bin/qemu-aarch64-static" ];
}
```
