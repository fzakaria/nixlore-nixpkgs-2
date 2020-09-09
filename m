From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mumble-overlay: Build fails because ln doesn't want to overwrite file.
Date: Wed, 09 Sep 2020 13:51:55 +0000
Message-ID: <97542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97542
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mumble-overlay derivation fails to build, because `ln` notices there is a file already in place.
 
https://github.com/NixOS/nixpkgs/blob/855102edb92c43e867a740b8455b122ac5b6e0d6/pkgs/applications/networking/mumble/overlay.nix#L15

The full build log:
```
unpacking sources
unpacking source archive /nix/store/7mqdhhnvccshdbsa06s40dhxirmhws8w-source
source root is source
installing
ln: failed to create symbolic link './libmumble.so.1': File exists
builder for '/nix/store/0w2m4lh6kvf5h88qwcgrbi2k0na7rpbd-mumble-overlay-1.3.2.drv' failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97542
