From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch2: repair build
Date: Sat, 19 Aug 2023 14:36:20 +0000
Message-ID: <249747.rc1299204879@nixpkgs.nixlore.dev>
In-Reply-To: <249747.rc1297362018@nixpkgs.nixlore.dev>
References: <249747@nixpkgs.nixlore.dev> <249747.rc1297362018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249747#discussion_r1299204879
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notmuch2/default.nix b/pkgs/development/python-modules/notmuch2/default.nix
> @@ -20,17 +20,20 @@ buildPythonPackage {
> [...]
>    '';
> 
>    # no tests
>    doCheck = false;
>    pythonImportsCheck = [ "notmuch2" ];
> 
>    meta = with lib; {
> -    broken = stdenv.isDarwin;

AFAICT it was broken only on darwin. I suspect sourceRoot is handled slightly differently there, and that's why version.txt happened to be accessible on linux? I'm not sure really
