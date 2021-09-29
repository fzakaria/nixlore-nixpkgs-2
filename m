From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 21:11:23 +0000
Message-ID: <137069.rc718888199@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc718711979@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc718711979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718888199
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -5,12 +5,13 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "Keras";
> -  version = "2.4.3";
> +  pname = "keras";
> +  version = "2.6.0";
> +  format = "wheel";

Not easily, keras is built with bazel so it's a huge PITA to build from source. I propose that we start with the wheel build, and transitioning to building from source can be done in a separate PR.
