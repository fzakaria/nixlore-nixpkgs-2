From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 16:44:54 +0000
Message-ID: <113406.rc577770305@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577755640@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577755640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577770305
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
> @@ -52,6 +52,8 @@ buildPythonPackage rec {
>      popd
>    '';
>  
> +  pythonImportsCheck = [ "sopel" ];

One reason to keep it might be that if a future version bump moves the tests to a different directory or something in such a way that pytestCheckHook doesn't see them, the build could pass without the tests having _actually_ ran.
