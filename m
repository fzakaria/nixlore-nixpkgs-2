From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mediapipe: init at 0.8.6
Date: Fri, 27 Aug 2021 03:21:00 +0000
Message-ID: <132275.rc697124700@nixpkgs.nixlore.dev>
In-Reply-To: <132275.patch.b287c95e0b50@nixpkgs.nixlore.dev>
References: <132275@nixpkgs.nixlore.dev> <132275.patch.b287c95e0b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132275#discussion_r697124700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mediapipe";
> +  version = "0.8.6";
> +  format = "wheel";
> +
> +  disabled = !(isPy38 || isPy39);
> +
> +  pyInterpreterVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";

This sets an env. Can we move it to a let in?
