From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: Fix hash for 3.33
Date: Sun, 17 Jan 2021 08:56:46 +0000
Message-ID: <109547.rc559099976@nixpkgs.nixlore.dev>
In-Reply-To: <109547.patch.4e071707883d@nixpkgs.nixlore.dev>
References: <109547@nixpkgs.nixlore.dev> <109547.patch.4e071707883d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109547#discussion_r559099976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -97,6 +97,10 @@ stdenv.mkDerivation rec {
>      ${pythonEnv.interpreter} ./test.py --nowaf
>    '';
>  
> +  patches = [
> +    ./upstream-issue-336.patch # See https://gitlab.com/nsnam/ns-3-dev/-/issues/336

They solved the issue differently upstream. Do we want to fetchpatch https://gitlab.com/nsnam/ns-3-dev/-/commit/673004edae1112e6cb249b698aad856d728530fb.patch instead?
