From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-metrics-server: 0.6.2 -> 0.6.3
Date: Wed, 29 Mar 2023 08:36:12 +0000
Message-ID: <223199.r1362535820@nixpkgs.nixlore.dev>
In-Reply-To: <223199@nixpkgs.nixlore.dev>
References: <223199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223199#pullrequestreview-1362535820
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Got a http 400 error with `nixpkgs-review pr ..`? - also with other pr. - temp error? But did then check out the pr - its builds, run go tests and binary runs fine - approved. 

```
$ nix-build -A kubernetes-metrics-server
...
buildPhase completed in 49 seconds
running tests
ok      sigs.k8s.io/metrics-server/cmd/metrics-server/app/options       0.030s
ok      sigs.k8s.io/metrics-server/pkg/api      0.023s
ok      sigs.k8s.io/metrics-server/pkg/scraper  6.089s
ok      sigs.k8s.io/metrics-server/pkg/scraper/client/resource  0.023s
ok      sigs.k8s.io/metrics-server/pkg/server   0.022s
ok      sigs.k8s.io/metrics-server/pkg/storage  0.024s
ok      sigs.k8s.io/metrics-server/pkg/utils    0.007s
checkPhase completed in 58 seconds
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3
shrinking /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3/bin/metrics-server
checking for references to /build/ in /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3...
patching script interpreter paths in /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3
stripping (with command strip and flags -S) in  /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3/bin
/nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3

$ /nix/store/qwgji8ya35n9a7yzldvxzfkj4cdc2v0x-kubernetes-metrics-server-0.6.3/bin/metrics-server --help
Launch metrics-server

Usage:
   [flags]

Metrics server flags:

      --kubeconfig string                                                                                                                                                                                   
                The path to the kubeconfig used to connect to the Kubernetes API server and the Kubelets (defaults to in-cluster config)
...

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
