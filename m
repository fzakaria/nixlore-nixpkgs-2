From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.0.2 -> 6.1.2
Date: Sat, 24 Dec 2022 05:52:54 +0000
Message-ID: <207372.c1364467732@nixpkgs.nixlore.dev>
In-Reply-To: <207372@nixpkgs.nixlore.dev>
References: <207372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207372#issuecomment-1364467732
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks docker / moby:

```
# nix-env -iA docker
installing 'docker-20.10.21'
these 2 derivations will be built:
  /nix/store/y5ajqzl65nd48ipzqr29hi4w8vcp7l9m-moby-20.10.21.drv
  /nix/store/rdd3givxmz5ccljb3i0p9n7rsnfpilhy-docker-20.10.21.drv
building '/nix/store/y5ajqzl65nd48ipzqr29hi4w8vcp7l9m-moby-20.10.21.drv'...
unpacking sources
unpacking source archive /nix/store/2ixzbmhx6yakmcdwyq6zmcixfsh0d57d-source
source root is source
patching sources
applying patch /nix/store/qkphsxhsrny1zivc87knb15cafb1i5n7-buildkit-zfs.patch
patching file daemon/graphdriver/zfs/zfs.go
patching script interpreter paths in hack/make.sh hack/make/
hack/make.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash"
hack/make/build-integration-test-binary: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash"
hack/make/test-integration: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash"
hack/make/test-integration-cli: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash"
configuring
building

Removing bundles/

---> Making bundle: dynbinary (in bundles/dynbinary)
Building: bundles/dynbinary-daemon/dockerd-20.10.21
GOOS="linux" GOARCH="amd64" GOARM=""
# github.com/docker/docker/daemon/graphdriver/btrfs
.gopath/src/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:437:11: args.lim.max_referenced undefined (type _Ctype_struct_btrfs_qgroup_limit has no field or method max_referenced)
error: builder for '/nix/store/y5ajqzl65nd48ipzqr29hi4w8vcp7l9m-moby-20.10.21.drv' failed with exit code 2;
       last 10 log lines:
       > configuring
       > building
       >
       > Removing bundles/
       >
       > ---> Making bundle: dynbinary (in bundles/dynbinary)
       > Building: bundles/dynbinary-daemon/dockerd-20.10.21
       > GOOS="linux" GOARCH="amd64" GOARM=""
       > # github.com/docker/docker/daemon/graphdriver/btrfs
       > .gopath/src/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:437:11: args.lim.max_referenced undefined (type _Ctype_struct_btrfs_qgroup_limit has no field or method max_referenced)
       For full logs, run 'nix log /nix/store/y5ajqzl65nd48ipzqr29hi4w8vcp7l9m-moby-20.10.21.drv'.
error: 1 dependencies of derivation '/nix/store/rdd3givxmz5ccljb3i0p9n7rsnfpilhy-docker-20.10.21.drv' failed to build
```
