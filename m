From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:08:46 +0000
Message-ID: <246251.rc1278642469@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278642469
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> + { pkgs } :

This should explicitly list all the dependencies that you are currently accessing via `pkgs.` instead. This is what allows e.g. `mypkg.override` to work.

Example: `{ stdenv, lib, fetchFromGitHub, alsa-lib, freetype, curl, pkg-config, cmake, xorg }:`
