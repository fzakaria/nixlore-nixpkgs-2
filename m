From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Foxit Reader
Date: Wed, 07 Apr 2021 11:51:05 +0000
Message-ID: <110839.c814850961@nixpkgs.nixlore.dev>
In-Reply-To: <110839@nixpkgs.nixlore.dev>
References: <110839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110839#issuecomment-814850961
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After viewing the archlinux package I came up with this bash script:
```bash
file="FoxitReader.enu.setup.2.4.4.0911(r057d814).x64.run"

mkdir build

grep --only-matching --byte-offset --binary --text $'7z\xBC\xAF\x27\x1C' ${file} | cut -f1 -d: |
while read position; do
    dd if=${file} bs=1M iflag=skip_bytes status=none skip=${position} of="part.7z"
    7z x -bd -y -o"build" part.7z 1>/dev/null 2>&1 || true
done

rm -f part.7z
```
But when I try to create a derivation with nix, `dd` for some reason breaks the loop. When I commented out the `dd` and '7z` command it iterates through the loop with no issues.
```nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.callPackage ({ stdenv, lib, fetchzip, p7zip }:
  stdenv.mkDerivation rec {
    pname = "foxit-reader";
    version = "2.4.4.0911";

    src = fetchzip {
      url = "https://cdn01.foxitsoftware.com/pub/foxit/reader/desktop/linux/${lib.versions.major version}.x/${
          lib.versions.majorMinor version
        }/en_us/FoxitReader.enu.setup.${version}.x64.run.tar.gz";
      sha256 = "0ff4xs9ipc7sswq0czfhpsd7qw7niw0zsf9wgsqhbbgzcpbdhcb7";
    };

    nativeBuildInputs = [ p7zip ];

    buildPhase = ''
      file=$src/*.run

      mkdir build

      grep --only-matching --byte-offset --binary --text $'7z\xBC\xAF\x27\x1C' $file | cut -f1 -d: |
      while read position; do
        echo $position
        dd if=$file bs=1M iflag=skip_bytes status=none skip=$position of="part.7z"
        7z x -bd -y -o"build" part.7z 1>/dev/null 2>&1 || true
      done

      rm -f part.7z
    '';
  }) { }
  ```
