From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging grpc-tools from grpc-node
Date: Fri, 22 Jan 2021 22:48:07 +0000
Message-ID: <93173.c765729332@nixpkgs.nixlore.dev>
In-Reply-To: <93173@nixpkgs.nixlore.dev>
References: <93173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93173#issuecomment-765729332
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to do this with:

```nix
{ stdenv
, protobuf
, cmake
, jq
, fetchgit
, bash
}:

let
  repo = fetchgit {
    url = "https://github.com/grpc/grpc-node.git";
    sha256 = "1a7l91kxc3g7mqfqvhc3nb7zy0n21ifs5ck0qqg09qh3f44q04xm";
    fetchSubmodules = true;
  };
in
stdenv.mkDerivation {
  name = "grpc_node_plugin";
  src = repo;
  # src = "${repo}/packages/grpc-tools";
  nativeBuildInputs = [ bash cmake jq ];
  dontUseCmakeConfigure = true;
  buildPhase = ''
    bash ./packages/grpc-tools/build_binaries.sh
  '';
}
```

Didn't work... Some cmake errors.
