From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/aaaaxy: init
Date: Wed, 12 Apr 2023 14:42:48 +0000
Message-ID: <225222.rc1164241927@nixpkgs.nixlore.dev>
In-Reply-To: <225222.patch.6032e0050429@nixpkgs.nixlore.dev>
References: <225222@nixpkgs.nixlore.dev> <225222.patch.6032e0050429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225222#discussion_r1164241927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -40,11 +41,17 @@ buildGoModule rec {
> [...]
>      # Without patching, "go run" fails with the error message:
>      # package github.com/google/go-licenses: no Go files in /build/source/vendor/github.com/google/go-licenses
>      substituteInPlace scripts/build-licenses.sh --replace \
>        '$GO run ''${GO_FLAGS} github.com/google/go-licenses' 'go-licenses'
> +
> +    patchShebangs scripts/
> +    substituteInPlace scripts/regression-test-demo.sh --replace \
> +      'sh scripts/run-timedemo.sh' "$testing_infra/scripts/run-timedemo.sh"

```suggestion
    substituteInPlace scripts/regression-test-demo.sh \
      --replace 'sh scripts/run-timedemo.sh' "$testing_infra/scripts/run-timedemo.sh"
```
