From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang: fix cross compilation
Date: Mon, 18 Jan 2021 18:26:19 +0000
Message-ID: <100835.rc559738823@nixpkgs.nixlore.dev>
In-Reply-To: <100835.patch.8cbfee4c55a2@nixpkgs.nixlore.dev>
References: <100835@nixpkgs.nixlore.dev> <100835.patch.8cbfee4c55a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100835#discussion_r559738823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -85,12 +98,13 @@ in stdenv.mkDerivation ({
>      ++ optional enableThreads "--enable-threads"
>      ++ optional enableSmpSupport "--enable-smp-support"
>      ++ optional enableKernelPoll "--enable-kernel-poll"
> -    ++ optional enableHipe "--enable-hipe"
> +    ++ optional hipeSupport "--enable-hipe"

```suggestion
    ++ optional (enableHipe && !isCross) "--enable-hipe"
```

But honestly I would prefer an asset and throw here because people will be confused why hipe is disabled when cross compiling.
