From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5: fix dev output, remove refs to /build from compiler wrappers
Date: Thu, 16 Mar 2023 13:38:13 +0000
Message-ID: <221477.rc1138680138@nixpkgs.nixlore.dev>
In-Reply-To: <221477.patch.1030709e0f22@nixpkgs.nixlore.dev>
References: <221477@nixpkgs.nixlore.dev> <221477.patch.1030709e0f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221477#discussion_r1138680138
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -91,6 +91,20 @@ stdenv.mkDerivation rec {
>      moveToOutput 'bin/h5pcc' "''${!outputDev}"
>    '';
>  
> +  postFixup = ''
> +    # Remove reference to /build, which get introduced

If you would move the comment out of the bash line the hash of the derivation would not change upon just changing the comment.
