From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: init at 0.8.0
Date: Wed, 16 Aug 2023 02:09:49 +0000
Message-ID: <248470.rc1295309005@nixpkgs.nixlore.dev>
In-Reply-To: <248470.rc1295248522@nixpkgs.nixlore.dev>
References: <248470@nixpkgs.nixlore.dev> <248470.rc1295248522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248470#discussion_r1295309005
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/immer/default.nix b/pkgs/development/libraries/immer/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv

I believe there is no compilation happening, but the headers are installed with `cmake` and the project's `CMakeLists.txt` configuration requires cpp compiler to be present. I can try patching `CMakeLists.txt`, but I think it is simpler to just use `stdenv` here
