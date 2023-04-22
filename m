From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Sat, 22 Apr 2023 10:56:19 +0000
Message-ID: <227057.rc1174375302@nixpkgs.nixlore.dev>
In-Reply-To: <227057.rc1174360010@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev> <227057.rc1174360010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#discussion_r1174375302
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -174,6 +174,10 @@ stdenv.mkDerivation {
>      inherit boostBuildPatches;
>    };
>  
> +  postPatch = ''
> +    patchShebangs tools/build/src/engine/build.sh
> +  '';

I was wondering whether that would be necessary or not, now I think I understand that without the version check there are a lot of rebuilds, correct?
