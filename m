From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.libredirect: build empty outputs on static stdenv
Date: Sat, 08 Jan 2022 13:41:19 +0000
Message-ID: <152452.rc780670088@nixpkgs.nixlore.dev>
In-Reply-To: <152452.patch.f87971227015@nixpkgs.nixlore.dev>
References: <152452@nixpkgs.nixlore.dev> <152452.patch.f87971227015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152452#discussion_r780670088
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -1,6 +1,22 @@
> [...]
> +then throw ''
> +  libredirect is not available on static builds.
> +
> +  Please fix your derivation to not depend on libredirect on static
> +  builds, using something like following:
> +
> +    nativeBuildInputs =
> +      lib.optional (!stdenv.hostPlatform.isStatic) libredirect;

```suggestion
      lib.optional (!stdenv.buildPlatform.isStatic) libredirect;
```
because you can only use libredirect on executables from the build platform in cross.
