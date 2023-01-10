From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 10 Jan 2023 14:28:59 +0000
Message-ID: <208793.rc1065851935@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1065851935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
> @@ -0,0 +1,41 @@
> [...]
> +            --prefix ANDROID_SDK_ROOT : $ANDROID_SDK_ROOT
> +        fi
> +      done
> +    done
> +
> +    # Wrap sdkmanager script
> +    wrapProgram $ANDROID_SDK_ROOT/cmdline-tools/${cmdLineToolsVersion}/bin/sdkmanager \
> +      --prefix PATH : ${pkgs.jdk11}/bin \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ pkgs.jdk11 ]} \
```
