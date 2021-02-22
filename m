From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 17:43:51 +0000
Message-ID: <114000.rc580452145@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r580452145
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,119 @@
> [...]
> +, cairo
> +, libdrm
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "plymouth";
> -  version = "0.9.4";
> +  version = "2020-12-07";

If we use the `git describe` format, `version = "0.9.5-29-gc4ced2a"`, then the version numbers will remain monotonic if we switch back to a release. This format also works with `fetchFromGit*`, so we can use `rev = version` below.
