From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: 0.12.0 -> 0.13.2
Date: Thu, 17 Aug 2023 04:33:53 +0000
Message-ID: <247183.rc1296663468@nixpkgs.nixlore.dev>
In-Reply-To: <247183.rc1296040935@nixpkgs.nixlore.dev>
References: <247183@nixpkgs.nixlore.dev> <247183.rc1296040935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247183#discussion_r1296663468
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -2,34 +2,40 @@
> [...]
> +    url =
> +      "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}-x64.AppImage";
> +    hash =
> +      "sha512-WuItdQ/hDxbZZ3zulHI74NUkuYfesV/31rA1gPakCFgX2hpPrmKzwUez2vqt4N5qrGyphrR0bcelUatGZhOn5A==";
>    };
> +  appimageContents = appimageTools.extract { inherit name src; };
> +in appimageTools.wrapType2 rec {
> +  inherit name pname src;

https://github.com/nixos/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L60-L72
If you didn't specify `name`, you would need to specify `pname` and `version`. Since `name` is specified it seems fine.
