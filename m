From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vmprof: fix build
Date: Sat, 20 May 2023 20:04:06 +0000
Message-ID: <233066.rc1199654278@nixpkgs.nixlore.dev>
In-Reply-To: <233066.patch.fb55842f43dd@nixpkgs.nixlore.dev>
References: <233066@nixpkgs.nixlore.dev> <233066.patch.fb55842f43dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233066#discussion_r1199654278
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vmprof/default.nix b/pkgs/development/python-modules/vmprof/default.nix
> @@ -21,6 +22,23 @@ buildPythonPackage rec {
>    buildInputs = [ libunwind ];
>    propagatedBuildInputs = [ colorama requests six pytz ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "${pname}-python-3.10-compat.patch";
> +      url = "https://github.com/vmprof/vmprof-python/pull/198.patch";

For merged PRs, please use the commits that actually end up in an upstream branch. The PRs (or the commits behind them) can in theory disappear. In this case the commit/url would be https://github.com/vmprof/vmprof-python/commit/e4e99e5aa677f96d1970d88c8a439f995f429f85.patch
