From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Wed, 08 Mar 2023 20:42:32 +0000
Message-ID: <219954.c1460850713@nixpkgs.nixlore.dev>
In-Reply-To: <219954@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954#issuecomment-1460850713
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment!

> nix-prefetch-url --unpack https://github.com/ppy/osu/releases/download/2023.305.0/osu.app.Intel.zip

This still outputs the incorrect sha256:
```
$ nix hash to-sri --type sha256 $(nix-prefetch-url --unpack https://github.com/ppy/osu/releases/download/2023.305.0/osu.app.Intel.zip)                                                                                                                                                                                                                                                                                                                                                                   
path is '/nix/store/473x8g03s583w0ai76c5666z799m6g3z-osu.app.Intel.zip'
sha256-7LV/Vr44ntNuNVBhmhMxdQjdX92+caCBULJ9jp/GJrk
```
```
$ nix-build -E "(import <nixpkgs> {}).fetchzip {url = \"https://github.com/ppy/osu/releases/download/2023.305.0/osu.app.Intel.zip\"; sha256=\"\"; stripRoot = false; }"                                                                                                                                                                                                                                                                                                                                  
......
unpacking source archive /private/tmp/nix-build-source.drv-0/osu.app.Intel.zip
error: hash mismatch in fixed-output derivation '/nix/store/x20jjkjqaxvaqlgralsj2rn3zh8bawxg-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-Er48BIzJlSzDaGb6IfhZoV62kj5GJ/rw9ifUw+ZCJkc=
error: build of '/nix/store/rf0mkwvlvbqymjdlayfpzwb0kqc32ww1-source.drv' failed
```
