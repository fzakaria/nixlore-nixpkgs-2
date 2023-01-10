From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 10 Jan 2023 14:30:47 +0000
Message-ID: <208793.rc1065854092@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1065854092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -1,26 +1,42 @@
> [...]
> +        fi
> +      done
> +    done
> +
> +    # Wrap monitor script
> +    wrapProgram $PWD/monitor \
> +      --prefix PATH : ${pkgs.jdk8}/bin \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.xorg.libX11 pkgs.xorg.libXtst ]}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath with pkgs; [ xorg.libX11 xorg.libXtst ]}
```
