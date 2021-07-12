From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Mon, 12 Jul 2021 04:47:10 +0000
Message-ID: <129881.rc667621037@nixpkgs.nixlore.dev>
In-Reply-To: <129881.rc667532928@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev> <129881.rc667532928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#discussion_r667621037
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  registry = "file://local-registry";
> +
> +  preBuild = ''
> +    export REGISTRY_TRANSPORT_PROTO_INCLUDES=${ic}/rs/registry/transport/proto
> +    export IC_BASE_TYPES_PROTO_INCLUDES=${ic}/rs/types/base_types/proto
> +    export IC_PROTOBUF_PROTO_INCLUDES=${ic}/rs/protobuf/def
> +    export IC_NNS_COMMON_PROTO_INCLUDES=${ic}/rs/nns/common/proto
> +    export PROTOC=$(which protoc)

this is not the same thing, because I need to protoc to be the native form,

when cross compiling, if you do ${protoc} you get the binary compiled for the target architecture

maybe there is a more idomatic way to do this
