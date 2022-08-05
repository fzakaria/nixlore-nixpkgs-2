From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.15 -> 3.17.1
Date: Fri, 05 Aug 2022 05:43:41 +0000
Message-ID: <185177.rc938461769@nixpkgs.nixlore.dev>
In-Reply-To: <185177.rc938449812@nixpkgs.nixlore.dev>
References: <185177@nixpkgs.nixlore.dev> <185177.rc938449812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185177#discussion_r938461769
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -11,6 +11,7 @@
>  , yajl
>  , nixosTests
>  , criu
> +, protobufc

Ah, lxd only uses the binaries and calls them.
```
In file included from /nix/store/sfg8lcmcgq7fm3p7aafrgdzbl5879rfs-criu-3.17.1-dev/include/criu/criu.h:25,
                 from src/checkpoint.c:30:
/nix/store/sfg8lcmcgq7fm3p7aafrgdzbl5879rfs-criu-3.17.1-dev/include/criu/rpc.pb-c.h:7:10: fatal error: protobuf-c/protobuf-c.h: No such file or directory
    7 | #include <protobuf-c/protobuf-c.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
Yeah, I overlooked that the criu headers include protobufc so this needs to be propagated.
