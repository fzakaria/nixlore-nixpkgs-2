From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging grpc-tools from grpc-node
Date: Mon, 30 Jun 2025 09:57:08 +0000
Message-ID: <93173.c3018531649@nixpkgs.nixlore.dev>
In-Reply-To: <93173@nixpkgs.nixlore.dev>
References: <93173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93173#issuecomment-3018531649
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I also need the `grpc_tools_node_protoc` binary produced by `grpc-node` according to https://github.com/grpc/grpc-node/blob/master/packages/grpc-tools/README.md but doing `nix-shell -p grpc-tools` does not bring this executable back

@nzhang-zh if you have an idea…

**EDIT**: seems like `grpc_tools_node_protoc` is defined as
```
$ /nix/store/6vf38sbabgii6x9fihjm0x60f34pqzx6-grpc-tools-1.12.4/bin/protoc --plugin=protoc-gen-grpc=/nix/store/6vf38sbabgii6x9fihjm0x60f34pqzx6-grpc-tools-1.12.4/bin/grpc_node_plugin
```
(fixing the hash of course)
according to https://github.com/grpc/grpc-node/blob/179dbfaeccc19bce786788a6b8e986990ab51329/packages/grpc-tools/bin/protoc.js (at least it is basically what the node script is doing). We should add one executable there that does this for these two binaries

https://github.com/grpc/grpc-node/blob/179dbfaeccc19bce786788a6b8e986990ab51329/packages/grpc-tools/package.json#L19-L21
