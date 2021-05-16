From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 05:07:54 +0000
Message-ID: <123197.rc633042909@nixpkgs.nixlore.dev>
In-Reply-To: <123197.patch.4c9600e1885b@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.patch.4c9600e1885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633042909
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

This is the other error after we get past the configure script issue:

```
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc: In member function 'virtual google::protobuf::uint8* tensorflow::GraphDef::_InternalSerialize(google::protobuf::uint8*, google::protobuf::io::EpsCopyOutputStrea
m*) const':
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:5901:21: warning: 'google::protobuf::int32 tensorflow::GraphDef::version() const' is deprecated [-Wdeprecated-declarations]
   if (this->version() != 0) {
                     ^
In file included from Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:4:0:
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.h:8145:39: note: declared here
 inline ::PROTOBUF_NAMESPACE_ID::int32 GraphDef::version() const {
                                       ^~~~~~~~
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc: In member function 'virtual size_t tensorflow::GraphDef::ByteSizeLong() const':
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:5945:21: warning: 'google::protobuf::int32 tensorflow::GraphDef::version() const' is deprecated [-Wdeprecated-declarations]
   if (this->version() != 0) {
                     ^
In file included from Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:4:0:
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.h:8145:39: note: declared here
 inline ::PROTOBUF_NAMESPACE_ID::int32 GraphDef::version() const {
                                       ^~~~~~~~
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc: In member function 'void tensorflow::GraphDef::MergeFrom(const tensorflow::GraphDef&)':
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:5986:20: warning: 'google::protobuf::int32 tensorflow::GraphDef::version() const' is deprecated [-Wdeprecated-declarations]
   if (from.version() != 0) {
                    ^
In file included from Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc:4:0:
Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.h:8145:39: note: declared here
 inline ::PROTOBUF_NAMESPACE_ID::int32 GraphDef::version() const {
                                       ^~~~~~~~
```

I'm not sure if this is the right way to handle it or not, but it builds at least.
