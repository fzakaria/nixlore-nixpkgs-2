From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: Fix build on Rosetta and musl arm64
Date: Mon, 03 Jul 2023 13:53:41 +0000
Message-ID: <241281.rc1250928077@nixpkgs.nixlore.dev>
In-Reply-To: <241281.patch.4a7d3a4cec3b@nixpkgs.nixlore.dev>
References: <241281@nixpkgs.nixlore.dev> <241281.patch.4a7d3a4cec3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241281#discussion_r1250928077
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-kOXpPMck5OvhLt6A3xY0Bjx6hVaSaFkZv+YLVWyb0J4=";
>    };
>  
> +  # Appears to fail on Rosetta and Musl on aarch64: https://github.com/NixOS/nixpkgs/pull/233306
> +  postPatch = if stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isArm64) || true then ''

```suggestion
  postPatch = if stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64) then ''
```
