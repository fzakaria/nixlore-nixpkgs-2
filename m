From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: corepack wrappers package
Date: Wed, 09 Aug 2023 11:37:55 +0000
Message-ID: <244646.rc1288351294@nixpkgs.nixlore.dev>
In-Reply-To: <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
References: <244646@nixpkgs.nixlore.dev> <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244646#discussion_r1288351294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/corepack.nix b/pkgs/development/web/nodejs/corepack.nix
> @@ -0,0 +1,28 @@
> [...]
> +  inherit (nodejs) version;
> +in
> +stdenv.mkDerivation {
> +  name = "corepack-nodejs-${version}";
> +
> +  nativeBuildInputs = [ nodejs ];
> +
> +  unpackPhase = "true";

```suggestion
  dontUnpack = true;
```
