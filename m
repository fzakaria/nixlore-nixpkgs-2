From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 20:22:42 +0000
Message-ID: <194099.rc1107681920@nixpkgs.nixlore.dev>
In-Reply-To: <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev> <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#discussion_r1107681920
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  buildInputs = [ zig ];
> +
> +  buildPhase = ''
> +    export HOME="$(mktemp -d)"
> +    zig build -Dcpu=baseline -Drelease-safe
> +  '';

The phase definition looks reasonable. There is a convention to allod users to plug arbitrary code before and after the phase by defining their own `preBuild` / `postBuild` hooks. To do that each phase usually defines pre/post hook. I suggest the following definition:

```
  buildPhase = ''
    runHook preBuild

    export HOME="$(mktemp -d)"
    zig build -Dcpu=baseline -Drelease-safe

    runHook postBuild
  '';
```

You almost always see these `runHook` calls in `*Phase` functions.
