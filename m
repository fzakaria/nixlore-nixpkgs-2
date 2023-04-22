From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: prost-build needs protobuf
Date: Sat, 22 Apr 2023 12:41:46 +0000
Message-ID: <189026.rc1174407462@nixpkgs.nixlore.dev>
In-Reply-To: <189026.patch.66ba8b81a56c@nixpkgs.nixlore.dev>
References: <189026@nixpkgs.nixlore.dev> <189026.patch.66ba8b81a56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189026#discussion_r1174407462
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -202,6 +203,11 @@ in
>      buildInputs = [ pango ];
>    };
>  
> +  prost-build = attrs: {
> +    nativeBuildInputs = [ protobuf ];
> +    PROTOC = "${lib.getBin protobuf}/bin/protoc";

```suggestion
    PROTOC = lib.getExe buildPackages.protobuf;
```
