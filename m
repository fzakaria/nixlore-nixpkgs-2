From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update fcitx5 and its plugins
Date: Thu, 07 Jul 2022 13:14:50 +0000
Message-ID: <180244.c1177595754@nixpkgs.nixlore.dev>
In-Reply-To: <180244@nixpkgs.nixlore.dev>
References: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244#issuecomment-1177595754
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**fail buliding**
fcitx5-configtool fails to building on my machine.

 Here is the log.
By not providing "FindKF5Plasma.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "KF5Plasma", but CMake did not find one.

  Could not find a package configuration file provided by "KF5Plasma" with
  any of the following names:

    KF5PlasmaConfig.cmake
    kf5plasma-config.cmake

  Add the installation prefix of "KF5Plasma" to CMAKE_PREFIX_PATH or set
  "KF5Plasma_DIR" to a directory containing one of the above files.  If
  "KF5Plasma" provides a separate development package or SDK, be sure it has
  been installed.

commit: 5569f0f2ebe6de5b5f60de9ec3c89a9b44aedf66
bulid command: `nix build --impure --expr 'with (builtins.getFlake (toString ./.)).legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-rime rime-data ]; }'` or `nix build '.#fcixt5-configtool'`

**Some success**
- fcitx5
- librime
- fcitx5-rime

**Tips**
Try to use `nix store --delete` to delete some existing building on your machine. And then rebuild it again with sandbox.
