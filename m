From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.0.1 -> 4.0.5
Date: Sun, 28 Feb 2021 20:03:27 +0000
Message-ID: <114562.rc584352513@nixpkgs.nixlore.dev>
In-Reply-To: <114562.rc584351097@nixpkgs.nixlore.dev>
References: <114562@nixpkgs.nixlore.dev> <114562.rc584351097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114562#discussion_r584352513
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -30,6 +30,14 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "./bootstrap.sh";
>  
> +  # If static builds are disabled, `make all-am` will fail to find libyara.a and
> +  # cause a build failure. It appears that somewhere between yara 4.0.1 and
> +  # 4.0.5, linking the yara binaries dynamically against libyara.so was broken.
> +  #
> +  # Current yara master already has a fix for it, see commit 52e6866. On the

Done!
