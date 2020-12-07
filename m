From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Mon, 07 Dec 2020 21:36:02 +0000
Message-ID: <105709.rc537850233@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r537850233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    shortAbcRev = builtins.substring 0 7 localAbc-verifier.rev;
> +  in ''
> +    chmod -R u+w .
> +    make config-${cc}
> +    echo 'ABCEXTERNAL = ${localAbc-verifier}/bin/abc' >> Makefile.conf
> +
> +    # we have to do this ourselves for some reason...
> +    (cd misc && ${protobuf}/bin/protoc --cpp_out ../backends/protobuf/ ./yosys.proto)

Better add `protobuf` to `nativeBuildInputs` - that way it works with cross compiling

```suggestion
    (cd misc && protoc --cpp_out ../backends/protobuf/ ./yosys.proto)
```
