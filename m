From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 10:31:36 +0000
Message-ID: <212328.rc1085089033@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085089033
X-GitHub-Login: milahu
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

to fix `ninja: error: manifest still dirty after 100 tries`

```
      # fix: ninja flatc
      mkdir -p $out/src/third_party/dart/.git/logs
      echo ${flutter-deps."src/third_party/dart".rev} > $out/src/third_party/dart/.git/logs/HEAD
```
