From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Mon, 01 Nov 2021 22:44:35 +0000
Message-ID: <143874.rc740577052@nixpkgs.nixlore.dev>
In-Reply-To: <143874.rc739876679@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.rc739876679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r740577052
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
> @@ -0,0 +1,19 @@
> +version : builtins.getAttr version {

Generally though you can find information on what buildPythonPackage does in the nixpkgs manual: https://nixos.org/manual/nixpkgs/stable/#python

>  In the buildPhase, it calls ${python.interpreter} setup.py bdist_wheel to build a wheel binary zipfile.
> 
> In the installPhase, it installs the wheel file using pip install *.whl.
> 
> In the postFixup phase, the wrapPythonPrograms bash function is called to wrap all programs in the $out/bin/* directory to include $PATH environment variable and add dependent libraries to script’s sys.path. 

I hope that helps :)
