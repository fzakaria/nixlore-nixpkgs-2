From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexdiff: init at unstable-2018-01-24
Date: Thu, 04 May 2023 16:41:06 +0000
Message-ID: <227971.rc1185260746@nixpkgs.nixlore.dev>
In-Reply-To: <227971.patch.f701114548ba@nixpkgs.nixlore.dev>
References: <227971@nixpkgs.nixlore.dev> <227971.patch.f701114548ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227971#discussion_r1185260746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexdiff/default.nix b/pkgs/tools/misc/hexdiff/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${stdenv.cc.targetPrefix}cc -o hexdiff hexdiff.c

```suggestion
    $CC -o hexdiff hexdiff.c
```
