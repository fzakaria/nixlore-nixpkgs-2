From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 18 Aug 2022 18:49:45 +0000
Message-ID: <186975.rc949490580@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r949490580
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -35,6 +35,9 @@
>  , writePython3
>  }:
>  
> +# Prevent infinite recursion error to happen with pkgs.pkgsCross.[ARCH]-darwin
> +assert go.GOOS == "darwin" -> throw "can't build container image for `darwin` with `dockerTools`";

I also get this error even with the `hello` package, so it's not specific to dockerTools.

```suggestion
```
