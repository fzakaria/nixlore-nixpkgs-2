From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: don't set trimpath for tests
Date: Sun, 24 Jul 2022 06:49:50 +0000
Message-ID: <182665.rc928205810@nixpkgs.nixlore.dev>
In-Reply-To: <182665.patch.64e6cc1a1d5f@nixpkgs.nixlore.dev>
References: <182665@nixpkgs.nixlore.dev> <182665.patch.64e6cc1a1d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182665#discussion_r928205810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -249,6 +249,8 @@ let
>      doCheck = args.doCheck or true;
>      checkPhase = args.checkPhase or ''
>        runHook preCheck
> +      # We do not set trimpath for tests, in case they reference test assets
> +      export GOFLAGS=${lib.optionalString (!proxyVendor) "-mod=vendor"}

Also overriding GOFLAGS might cause other regressions:

```suggestion
      export GOFLAGS=''${GOFLAGS//-trimpath/}
```
