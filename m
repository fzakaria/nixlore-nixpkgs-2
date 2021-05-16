From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 23:51:05 +0000
Message-ID: <123197.rc633157148@nixpkgs.nixlore.dev>
In-Reply-To: <123197.rc633042909@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.rc633042909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633157148
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cntk/default.nix b/pkgs/applications/science/math/cntk/default.nix
> @@ -33,6 +33,9 @@ in stdenv.mkDerivation rec {
>    # Force OpenMPI to use g++ in PATH.
>    OMPI_CXX = "g++";
>  
> +  # Uses some deprecated protobuf functions
> +  NIX_CFLAGS_COMPILE = ''-Wno-error=deprecated-declarations'';

`CFLAGS_COMPILE` does not seem to work, the `deprecated-declarations` end up as errors:

```
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc: In member function 'void tensorflow::GraphDef::MergeFrom(const tensorflow::GraphDef&)':
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:5986:20: error: 'google::protobuf::int32 tensorflow::GraphDef::version() const' is deprecated [-Werror=deprecated-declarations]
   if (from.version() != 0) {
                    ^
```

I'll make the change to double-quotes though.
