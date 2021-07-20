From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mysql-connector: Fix on darwin
Date: Tue, 20 Jul 2021 11:11:32 +0000
Message-ID: <130734.rc673027446@nixpkgs.nixlore.dev>
In-Reply-To: <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
References: <130734@nixpkgs.nixlore.dev> <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130734#discussion_r673027446
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -13,6 +13,17 @@ in buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # mysql-connector overrides MACOSX_DEPLOYMENT_TARGET to 11.
> +    # This makes the installation with nixpkgs fail. I suspect, that's
> +    # because stdenv.targetPlatform.darwinSdkVersion is (currently) set to
> +    # 10.12. The patch reverts
> +    # https://github.com/mysql/mysql-connector-python/commit/d1e89fd3d7391084cdf35b0806cb5d2a4b413654
> +    # I guess this patch might be removed once stdenv.targetPlatform.darwinSdkVersion

Just a comment: I'm not so sure about that. With the next version bump after that, it will be out of sync again and fail.
