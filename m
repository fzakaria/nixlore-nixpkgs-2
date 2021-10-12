From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Tue, 12 Oct 2021 01:10:12 +0000
Message-ID: <138641.rc726687374@nixpkgs.nixlore.dev>
In-Reply-To: <138641.rc726212544@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.rc726212544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r726687374
X-GitHub-Login: poscat0x04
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

I've reverted the change cause these two are not equivalent (`PROTOC_C = null` is equivalent to not setting PROTOC_C at all where `PROTOC_C = ""` is not). Your suggestion will cause a mass rebuild when mine does not.
