From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 08:58:46 +0000
Message-ID: <200756.rc1039318704@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655276@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1039318704
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,93 @@
> [...]
> +, jdk
> +, protobuf
> +, protoc-gen-grpc-java
> +, unzip
> +, version
> +, src
> +, srcIsBinary ? false
> +, outputHash ? null

Here I was trying to say: either `srcIsBinary` or `outputHash` must be set. I use `null` to denote an invalid value.
Another way to do it could be `{...}@attrs` and resolving it with `outputHash ? attrs`.
