From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:03:58 +0000
Message-ID: <212328.rc1085545372@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085089033@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085089033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085545372
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +          find ${src} -type f -name '.*' | xargs -I {} cp --no-preserve=mode,ownership {} $out/${name}
> +        else
> +          cp -P --no-preserve=mode,ownership ${src} $out/${name}
> +        fi
> +      '') flutter-deps))}
> +
> +      touch $out/src/third_party/dart/build/config/gclient_args.gni
> +      cp $gitrev $out/src/flutter/build/git_revision.py

I'll use `flutter-deps` to check if it's a `fetchgit` call, if it is then I'll pull the rev like you have it. This would make it scale up better.
