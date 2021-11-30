From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Tue, 30 Nov 2021 22:08:01 +0000
Message-ID: <147506.rc759698204@nixpkgs.nixlore.dev>
In-Reply-To: <147506.rc759596227@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev> <147506.rc759596227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#discussion_r759698204
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -130,6 +134,35 @@ let
>  
>        # install the missing headers for node-gyp
>        cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node
> +
> +      # assemble a static v8 library and put it in the 'libv8' output
> +      mkdir -p $libv8/lib
> +      pushd out/Release/obj.target
> +      find . -path "./torque_*/**/*.o" -or -path "./v8*/**/*.o" | sort | uniq >files

Yeah, good point. It's probably a bit faster.
