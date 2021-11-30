From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkg-config: always pass --static in static builds
Date: Tue, 30 Nov 2021 13:48:54 +0000
Message-ID: <147958.rc759295283@nixpkgs.nixlore.dev>
In-Reply-To: <147958.patch.bbfaaefabfbf@nixpkgs.nixlore.dev>
References: <147958@nixpkgs.nixlore.dev> <147958.patch.bbfaaefabfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147958#discussion_r759295283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation {
>    dontBuild = true;
>    dontConfigure = true;
>  
> +  addFlags = lib.optional stdenv.targetPlatform.isStatic "--static";

```suggestion
  # additional command line flags passed to patchelf
  addFlags = lib.optional stdenv.targetPlatform.isStatic "--static";
```
