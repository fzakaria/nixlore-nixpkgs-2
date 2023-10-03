From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Tue, 03 Oct 2023 14:09:05 +0000
Message-ID: <258801.c1745058667@nixpkgs.nixlore.dev>
In-Reply-To: <258801@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#issuecomment-1745058667
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Allow this variant?
> 
> ```diff
> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> index f380bf4fd6f6..c76bcc7aa094 100644
> --- a/pkgs/tools/system/netdata/default.nix
> +++ b/pkgs/tools/system/netdata/default.nix
> @@ -2,13 +2,13 @@
>  , CoreFoundation, IOKit, libossp_uuid
>  , nixosTests
>  , netdata-go-plugins
> -, bash, curl, jemalloc, libuv, zlib, libyaml
> +, bash, curl, jemalloc, json_c, libuv, zlib, libyaml
>  , libcap, libuuid, lm_sensors, protobuf
>  , withCups ? false, cups
>  , withDBengine ? true, lz4
>  , withIpmi ? (!stdenv.isDarwin), freeipmi
>  , withNetfilter ? (!stdenv.isDarwin), libmnl, libnetfilter_acct
> -, withCloud ? (!stdenv.isDarwin), json_c
> +, withCloud ? false
>  , withCloudUi ? false
>  , withConnPubSub ? false, google-cloud-cpp, grpc
>  , withConnPrometheus ? false, snappy
> @@ -42,14 +42,13 @@ stdenv.mkDerivation rec {
> 
>    nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper protobuf ];
>    # bash is only used to rewrite shebangs
> -  buildInputs = [ bash curl jemalloc libuv zlib libyaml ]
> +  buildInputs = [ bash curl jemalloc json_c libuv zlib libyaml ]
>      ++ lib.optionals stdenv.isDarwin [ CoreFoundation IOKit libossp_uuid ]
>      ++ lib.optionals (!stdenv.isDarwin) [ libcap libuuid ]
>      ++ lib.optionals withCups [ cups ]
>      ++ lib.optionals withDBengine [ lz4 ]
>      ++ lib.optionals withIpmi [ freeipmi ]
>      ++ lib.optionals withNetfilter [ libmnl libnetfilter_acct ]
> -    ++ lib.optionals withCloud [ json_c ]
>      ++ lib.optionals withConnPubSub [ google-cloud-cpp grpc ]
>      ++ lib.optionals withConnPrometheus [ snappy ]
>      ++ lib.optionals (withCloud || withConnPrometheus) [ protobuf ]
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index 9718a46468eb..6194c4fae07b 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -10213,6 +10213,13 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
>      protobuf = protobuf3_21;
>    };
> +
> +  netdataCloud = callPackage ../tools/system/netdata {
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
> +    protobuf = protobuf3_21;
> +    withCloud = true;
> +    withCloudUi = true;
> +  };
>    # Exposed here so the bots can auto-upgrade it
>    netdata-go-plugins = callPackage ../tools/system/netdata/go.d.plugin.nix { };
> ```

Sounds good actually, but please add a release notes to mention that we decided to remove the cloud and the cloud UI from the default `netdata`.
