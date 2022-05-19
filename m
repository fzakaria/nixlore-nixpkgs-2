From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Thu, 19 May 2022 17:26:40 +0000
Message-ID: <173435.rc877334385@nixpkgs.nixlore.dev>
In-Reply-To: <173435.patch.2294dace6ae3@nixpkgs.nixlore.dev>
References: <173435@nixpkgs.nixlore.dev> <173435.patch.2294dace6ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173435#discussion_r877334385
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -27,6 +28,13 @@ let
>      patches = [
>        ./tag-date.patch
>        ./setuptools-distutils-C++.patch
> +      # Use sysconfigdata to find headers. Fixes cross-compilation of extension modules.
> +      (fetchpatch {

Is fetchpatch allowed here? Think this is somewhere in the bootstrap, hence causing the eval failure?
