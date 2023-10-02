From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Mon, 02 Oct 2023 07:14:23 +0000
Message-ID: <254714.rc1342344833@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1334750469@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1334750469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1342344833
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  archSha256 =
> +    if stdenv.system == "aarch64-linux"
> +    then arm64Sha256
> +    else linux64Sha256;
> +
> +  src = fetchurl {
> +    url = "https://www.qhyccd.com/file/repository/publish/SDK/${strippedVersion}/sdk_${toString archSuffix}_${version}.tgz";

regarding the `/usr/local` I replied above - https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1342339611
