From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sat, 13 Nov 2021 21:35:30 +0000
Message-ID: <145795.c968139317@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#issuecomment-968139317
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I can't build 3.5.1, if I set vendorSha256 it fails trying to go get with git:

```
DEPRECATED!!! Use build.sh script instead.

% 'env' 'GO111MODULE=off' 'go' 'get' 'github.com/myitcv/gobin'
stderr: go: missing Git command. See https://golang.org/s/gogetcmd
stderr: package github.com/myitcv/gobin: exec: "git": executable file not found in $PATH
FAIL: (code:1):
  % 'env' 'GO111MODULE=off' 'go' 'get' 'github.com/myitcv/gobin'
```

If I keep the same style as `3.4.nix` it complains about `go mod vendor`:

```
DEPRECATED!!! Use build.sh script instead.

go: inconsistent vendoring in /build/source:
        github.com/bgentry/speakeasy@v0.1.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/dustin/go-humanize@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/spf13/cobra@v1.1.3: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/bbolt@v1.3.6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/api/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/client/pkg/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/client/v2@v2.305.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/client/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/etcdctl/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/etcdutl/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/pkg/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/raft/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/server/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/tests/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.uber.org/zap@v1.17.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/time@v0.0.0-20210220033141-f8bda1e9f3ba: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/grpc@v1.38.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        gopkg.in/cheggaaa/pb.v1@v1.0.28: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        go.etcd.io/etcd/api/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/client/pkg/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/client/v2: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/client/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/etcdctl/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/etcdutl/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/pkg/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/raft/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/server/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        go.etcd.io/etcd/tests/v3: is replaced in go.mod, but not marked as replaced in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
must be run from 'go.etcd.io/etcd/v3' module directory
```

Also, I am not sure how to run NixOS tests.
