From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Mon, 11 Oct 2021 15:19:35 +0000
Message-ID: <138641.rc726212544@nixpkgs.nixlore.dev>
In-Reply-To: <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r726212544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -57,8 +66,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-tfo-client"
> +    "--enable-tfo-server"
> +  ] ++ lib.optionals withCacheDB [
> +    "--enable-cachedb"
> +    "--with-libhiredis=${hiredis}"
>    ];
>  
> +  PROTOC_C = if withDNSTAP then "${protobufc}/bin/protoc-c" else null;

```suggestion
  PROTOC_C = lib.optionalString withDNSTAP "${protobufc}/bin/protoc-c";
```
