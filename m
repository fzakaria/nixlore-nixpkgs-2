From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: cross-file: fix used linker
Date: Tue, 15 Jun 2021 00:43:51 +0000
Message-ID: <126567.rc651367611@nixpkgs.nixlore.dev>
In-Reply-To: <126567.patch.ac9dba58171e@nixpkgs.nixlore.dev>
References: <126567@nixpkgs.nixlore.dev> <126567.patch.ac9dba58171e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126567#discussion_r651367611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -301,6 +301,14 @@ in rec {
>                cpu_family = '${cpuFamily stdenv.targetPlatform}'
>                cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
>                endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
> +              
> +              ${if stdenv.targetPlatform.isAarch32 then "

```suggestion
              ${lib.optionalString stdenv.targetPlatform.isAarch32 "
```
