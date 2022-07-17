From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonModules.polars: mark as broken
Date: Sun, 17 Jul 2022 20:18:42 +0000
Message-ID: <181878.rc922890836@nixpkgs.nixlore.dev>
In-Reply-To: <181878.patch.e3958aeeb203@nixpkgs.nixlore.dev>
References: <181878@nixpkgs.nixlore.dev> <181878.patch.e3958aeeb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181878#discussion_r922890836
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -49,7 +49,33 @@ buildPythonPackage {
>    # ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    # Compiling arrow2 v0.10.1 (https://github.com/ritchie46/arrow2?branch=polars#da703ae3)

this error message only happens when you apply the patch in https://github.com/NixOS/nixpkgs/pull/167959#issuecomment-1173160111
