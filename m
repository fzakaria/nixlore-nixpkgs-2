From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Sun, 11 Jul 2021 20:42:00 +0000
Message-ID: <129881.rc667532937@nixpkgs.nixlore.dev>
In-Reply-To: <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev> <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#discussion_r667532937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  preBuild = ''
> +    export REGISTRY_TRANSPORT_PROTO_INCLUDES=${ic}/rs/registry/transport/proto
> +    export IC_BASE_TYPES_PROTO_INCLUDES=${ic}/rs/types/base_types/proto
> +    export IC_PROTOBUF_PROTO_INCLUDES=${ic}/rs/protobuf/def
> +    export IC_NNS_COMMON_PROTO_INCLUDES=${ic}/rs/nns/common/proto
> +    export PROTOC=$(which protoc)
> +    export OPENSSL_DIR=${openssl.dev}
> +    export OPENSSL_LIB_DIR=${openssl.out}/lib

```suggestion
    export OPENSSL_LIB_DIR=${openssl.lib}/lib
```
