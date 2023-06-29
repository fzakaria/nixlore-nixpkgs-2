From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Thu, 29 Jun 2023 14:04:58 +0000
Message-ID: <229810.rc1246670825@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1246670825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -83,6 +151,6 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
>      license = licenses.mit;
>  
>      # https://github.com/zcash/zcash/issues/4405
> -    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
> +    broken = clangStdenv.hostPlatform.isAarch64 && clangStdenv.hostPlatform.isDarwin;

```suggestion
    broken = with clangStdenv.hostPlatform; isAarch64 && isDarwin;
```
