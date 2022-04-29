From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Fri, 29 Apr 2022 15:16:32 +0000
Message-ID: <170113.rc861903736@nixpkgs.nixlore.dev>
In-Reply-To: <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r861903736
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "segyio";
> +  version = "1.9.9";
> +
> +  patches = [
> +    (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/equinor/segyio/pull/531.patch";

Can you link the PR as a comment and use the link the patch with the commit hash?

The reason for this is because if you change something in your PR (e.g.: the devs ask you to do something else), the way it currently is will make future builds to fail. With the commit hash this will not happen.
