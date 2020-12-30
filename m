From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Unbreak assorted python3 packages
Date: Wed, 30 Dec 2020 02:47:47 +0000
Message-ID: <107903.rc549917367@nixpkgs.nixlore.dev>
In-Reply-To: <107903.patch.76a7064097dd@nixpkgs.nixlore.dev>
References: <107903@nixpkgs.nixlore.dev> <107903.patch.76a7064097dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107903#discussion_r549917367
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
> @@ -9,9 +10,13 @@ buildPythonPackage rec {
> [...]
> -    sha256 = "13b05b17a941a9f4a90b16910b1ffac159448cff051a153da8ba4b4343ffa195";
>      inherit pname version;
> +    sha256 = "13b05b17a941a9f4a90b16910b1ffac159448cff051a153da8ba4b4343ffa195";
>    };
> +  patches = [ (fetchpatch {
> +    url = "https://github.com/imageio/imageio-ffmpeg/pull/43.patch";
> +    sha256 = "0d9kf4w6ldwag3s2dr9zjin6wrj66fnl4fn8379ci4q4qfsqgx3f";
> +  })];

refer to 2 previous patch comments
