From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnec2c: init at 4.4.12
Date: Fri, 30 Dec 2022 21:47:38 +0000
Message-ID: <208365.rc1059527815@nixpkgs.nixlore.dev>
In-Reply-To: <208365.patch.bab5a9ca87e0@nixpkgs.nixlore.dev>
References: <208365@nixpkgs.nixlore.dev> <208365.patch.bab5a9ca87e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208365#discussion_r1059527815
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xnec2c/default.nix b/pkgs/applications/science/physics/xnec2c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchurl
> +, autoreconfHook
> +, pkg-config
> +, which
> +, gtk3
> +, openblas
> +}:
> +

```suggestion

assert (!blas.isILP64) && (!lapack.isILP64);
```
ensure we use the LP64 interface.
