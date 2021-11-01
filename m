From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Mon, 01 Nov 2021 21:54:01 +0000
Message-ID: <143874.rc740554900@nixpkgs.nixlore.dev>
In-Reply-To: <143874.rc739876679@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.rc739876679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r740554900
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
> @@ -0,0 +1,19 @@
> +version : builtins.getAttr version {

Thanks for the confirmation! Another question I need to consult:

This project uses a customized script to build: https://github.com/panda3d/panda3d/blob/master/makepanda/makepanda.py

And it will create a "wheel" file as the result. What I can do is

1. Set `format = "other"` in `buildPythonPackage`.
2. Invoke the custom build script in `buildPhase` to generate the "wheel" file.

I think there needs to be a 3rd step to unpack the wheel and create the usual `site-packages` directory in `$out`, but I am not sure what's the best approach to achieve that. Can you help advise? Thanks!
