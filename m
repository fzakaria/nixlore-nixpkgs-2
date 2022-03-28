From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xash3d: init at 0.19.2
Date: Mon, 28 Mar 2022 13:57:10 +0000
Message-ID: <166081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
I want to add a package. It's xash3d. Nixos users will be able to install xash3d and play half-life. This nix script compiles xash3d and put it in $out/bin. You'll need a "valve" directory next to xash3d binaries to play half-life so this script also creates a symlink to the directory. 
This package doesn't provide a "valve" directory so you should specify it in installation comand. For example if you have the directory in /home/max/valve then installation command will look like this
`nix-env --argstr valve "/home/max/valve" -iA xash3d`
You must specify it as string with argstr because if you specify it like a path nix will create non-writeable directory somewhere in /nix/... with files from your "valve" directory and you won't be able to play because the "valve" directory contains all your saves in 'valve/save' and you won't be able to save the game.
In the end it should look like this in $out/bin
`lrwxrwxrwx 1 root root   58 jan  1  1970 valve -> /home/max/valve`
If you want to start playing just write "xash3d" in terminal after installation.

###### Things done


- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166081
base-commit: 7aaef4f8365ab5d6d4188937e8fd26d4a9c7907f
