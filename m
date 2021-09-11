From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Sat, 11 Sep 2021 16:08:24 +0000
Message-ID: <137069.rc706630292@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc705194361@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc705194361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r706630292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8710,6 +8722,16 @@ in {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    # See https://github.com/NixOS/patchelf/pull/256#issuecomment-915617721.
> +    # This can be removed once that PR is merged and released.
> +    patchelf = pkgs.patchelfUnstable.overrideAttrs(old: {

You should set name/pname+verison to reflect the unstable version.
