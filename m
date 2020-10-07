From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Wed, 07 Oct 2020 15:38:43 +0000
Message-ID: <99956.rc501113517@nixpkgs.nixlore.dev>
In-Reply-To: <99956.patch.15bfdf8e51e2@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev> <99956.patch.15bfdf8e51e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#discussion_r501113517
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -7,6 +7,12 @@ let
>  
>    inherit (pythonPackages) buildPythonPackage python isPy3k pyqt5 enum34;
>    inherit (pyqt5) sip;
> +  patches = (if lib.hasPrefix "5.14" pyqt5.version then

`lib.optional`
