From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab_server: fix build on darwin
Date: Thu, 14 Jul 2022 06:34:37 +0000
Message-ID: <181426.rc920799272@nixpkgs.nixlore.dev>
In-Reply-To: <181426.rc920790278@nixpkgs.nixlore.dev>
References: <181426@nixpkgs.nixlore.dev> <181426.rc920790278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181426#discussion_r920799272
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -77,6 +77,8 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # attempts to use trashcan, build env doesn't allow this
>      "test_delete"
> +    # server returns wrong status code

Yeah, but I assume that it's because of the sandbox.

I checked that jupyterlab starts, but I didn't try anything else.

https://user-images.githubusercontent.com/238528/178916507-c268de03-e312-4fb6-b95b-0c371c5ccd01.png
