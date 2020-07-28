From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: allow modSha256
Date: Tue, 28 Jul 2020 07:34:45 +0000
Message-ID: <93624.rc461377844@nixpkgs.nixlore.dev>
In-Reply-To: <93624.patch.67eecd42452f@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev> <93624.patch.67eecd42452f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624#discussion_r461377844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -88,6 +90,9 @@ let
>          exit 10
>        fi
>        go mod vendor
> +      if ${ lib.boolToString modvendorCopy }; then
> +        ${modvendor}/bin/modvendor -copy="**/*.c **/*.cc **/*.cpp **/*.cxx **/*.h **/*.hh **/*.hpp **/*.hxx **/*.inc **/*.m **/*.proto **/*.s **/*.S **/*.swig **/*.swigcxx **/*.sx **/*.syso" -v
> +      fi

Is this supported?

```suggestion
        ${modvendor}/bin/modvendor -copy="**/*" -v
      fi
```
