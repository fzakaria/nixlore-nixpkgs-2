From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.2 -> 1.3.7, separately build cpplite
Date: Mon, 17 May 2021 05:49:16 +0000
Message-ID: <122976.rc633237128@nixpkgs.nixlore.dev>
In-Reply-To: <122976.patch.6fffe72d9912@nixpkgs.nixlore.dev>
References: <122976@nixpkgs.nixlore.dev> <122976.patch.6fffe72d9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122976#discussion_r633237128
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
> @@ -1,19 +1,40 @@
> [...]
>    };
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = src_name;
> +  version = src_version;
> +
> +  src = sources;

This is just my preference, don't feel strongly about it though
```suggestion
let
  version = "1.3.7";
  src = fetchFromGitHub {
   owner  = "Azure";
    repo   = "azure-storage-fuse";
    rev    = "blobfuse-${src_version}-Linux";
    sha256 = "sha256-yihIuS4AG489U7eBi/p7H6S7Cg54kkQeNVCexxQZ60A=";
  };
  cpplite =
    stdenv.mkDerivation rec {
      pname = "cpplite";
      inherit version src;

      sourceRoot = "source/cpplite";
      patches = [ ./install-adls.patch ];

      cmakeFlags = [ "-DBUILD_ADLS=ON" "-DUSE_OPENSSL=OFF" ];

      buildInputs = [ curl libuuid gnutls ];
      nativeBuildInputs = [ cmake pkg-config ];
   };
in stdenv.mkDerivation rec {
  pname = "blobfuse";
  inherit version src;
```
