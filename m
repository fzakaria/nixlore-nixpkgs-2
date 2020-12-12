From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document `dontMoveLib64` variable controlling the fixup phase
Date: Sat, 12 Dec 2020 14:04:14 +0000
Message-ID: <90246.c743761067@nixpkgs.nixlore.dev>
In-Reply-To: <90246@nixpkgs.nixlore.dev>
References: <90246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90246#issuecomment-743761067
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to reproduce with
```nix
with import <nixpkgs> {};
  
stdenv.mkDerivation {
  name = "test";
  dontUnpack = true;
  installPhase = ''
    mkdir -p $out/lib{,64}
    echo 32 > $out/lib/test
    echo 64 > $out/lib64/test
  '';
}
```
but it does not silently override any contents in lib/, it prints an explicit message and fails the build:
```
moving /nix/store/85cdvfblldj22mpzr87vmxcd0fb5vlaw-test/lib64/* to /nix/store/85cdvfblldj22mpzr87vmxcd0fb5vlaw-test/lib
rmdir: failed to remove '/nix/store/85cdvfblldj22mpzr87vmxcd0fb5vlaw-test/lib64': Directory not empty
builder for '/nix/store/0xcaz1jp5622n5sz7by4lzvdf8i5d1fd-test.drv' failed with exit code 1
```
