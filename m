From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Fri, 19 Aug 2022 17:23:25 +0000
Message-ID: <173225.rc950417607@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950417607
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    libuuid
> +    openjdk11
> +    (python3.withPackages (p: with p; [
> +      psutil
> +      orderedmultidict
> +    ]))
> +  ];
> +

Running the unit tests is probably good. The default testing fires a whole regression test which is a bit much, but the following will just run the Unittests that run in a few seconds

```nix
  doCheck = true;
  checkPhase = ''
    runHook preCheck
    make -j $NIX_BUILD_CORES UnitTests
    ctest --output-on-failure
    runHook postCheck
    '';
```
