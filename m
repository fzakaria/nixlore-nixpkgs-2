From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: divided into lts package and stable
Date: Sat, 19 Nov 2022 00:06:58 +0000
Message-ID: <201487.rc1026986027@nixpkgs.nixlore.dev>
In-Reply-To: <201487.patch.0e0f4618cdb1@nixpkgs.nixlore.dev>
References: <201487@nixpkgs.nixlore.dev> <201487.patch.0e0f4618cdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201487#discussion_r1026986027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -6,71 +6,86 @@
> [...]
> +      xxHash zstd
> +    ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
>  
> -  postPatch = ''
> -    patchShebangs src/
> +    postPatch = ''
> +      patchShebangs src/
> +      patchShebangs cmake/ld.lld.in

```suggestion
      patchShebangs src/ cmake/ld.lld.in
```
