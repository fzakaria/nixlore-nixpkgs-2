From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin go
Date: Thu, 01 Jun 2023 22:50:29 +0000
Message-ID: <235467.c1572888974@nixpkgs.nixlore.dev>
In-Reply-To: <235467@nixpkgs.nixlore.dev>
References: <235467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235467#issuecomment-1572888974
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235467` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cloudflared
- kube-router

  20 packages built:

- browserpass
- dnsproxy
- erigon
- eris-go
- grafana-agent
- ipfs-cluster
- kubo
- kubo.systemd_unit
- kubo.systemd_unit_hardened
- open-policy-agent
- pcp
- prometheus-openldap-exporter
- protonmail-bridge
- python310Packages.ipwhl
- python310Packages.ipwhl.dist
- python311Packages.ipwhl
- python311Packages.ipwhl.dist
- sftpgo
- toxiproxy
- victoriametrics

Logs:

cloudflare
<pre>
copying path '/nix/store/q9aprm2y3jvc6zigvinbbnjbw97xhg2s-source' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/q9aprm2y3jvc6zigvinbbnjbw97xhg2s-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Building subPackage ./carrier
Building subPackage ./cfapi
Building subPackage ./cfio
Building subPackage ./cmd/cloudflared
Building subPackage ./cmd/cloudflared/access
Building subPackage ./cmd/cloudflared/cliutil
Building subPackage ./cmd/cloudflared/proxydns
Building subPackage ./cmd/cloudflared/tail
Building subPackage ./cmd/cloudflared/tunnel
Building subPackage ./cmd/cloudflared/updater
Building subPackage ./config
Building subPackage ./connection
Building subPackage ./credentials
Building subPackage ./datagramsession
Building subPackage ./edgediscovery
Building subPackage ./edgediscovery/allregions
Building subPackage ./features
Building subPackage ./h2mux
Building subPackage ./hello
Building subPackage ./ingress
Building subPackage ./ingress/middleware
Building subPackage ./internal/test
Building subPackage ./ipaccess
Building subPackage ./logger
Building subPackage ./management
Building subPackage ./metrics
Building subPackage ./orchestration
Building subPackage ./overwatch
Building subPackage ./packet
Building subPackage ./proxy
Building subPackage ./quic
Building subPackage ./quic/schema
Building subPackage ./retry
Building subPackage ./signal
Building subPackage ./socks
Building subPackage ./sshgen
Building subPackage ./stream
Building subPackage ./supervisor
Building subPackage ./tlsconfig
Building subPackage ./token
Building subPackage ./tracing
Building subPackage ./tunneldns
Building subPackage ./tunnelrpc
Building subPackage ./tunnelrpc/pogs
Building subPackage ./tunnelstate
Building subPackage ./validation
Building subPackage ./watcher
Building subPackage ./websocket
buildPhase completed in 42 seconds
running tests
ok      github.com/cloudflare/cloudflared/carrier       0.066s
ok      github.com/cloudflare/cloudflared/cfapi 0.006s
ok      github.com/cloudflare/cloudflared/cmd/cloudflared/access        0.017s
ok      github.com/cloudflare/cloudflared/cmd/cloudflared/tunnel        0.332s
ok      github.com/cloudflare/cloudflared/cmd/cloudflared/updater       0.021s
ok      github.com/cloudflare/cloudflared/config        0.011s
ok      github.com/cloudflare/cloudflared/connection    0.486s
ok      github.com/cloudflare/cloudflared/credentials   0.012s
ok      github.com/cloudflare/cloudflared/datagramsession       1.337s
ok      github.com/cloudflare/cloudflared/edgediscovery 0.005s
ok      github.com/cloudflare/cloudflared/edgediscovery/allregions      0.006s
ok      github.com/cloudflare/cloudflared/h2mux 1.660s
ok      github.com/cloudflare/cloudflared/hello 0.011s
ok      github.com/cloudflare/cloudflared/ingress       1.787s
?       github.com/cloudflare/cloudflared/internal/test [no test files]
ok      github.com/cloudflare/cloudflared/ipaccess      0.004s
ok      github.com/cloudflare/cloudflared/logger        0.005s
ok      github.com/cloudflare/cloudflared/management    6.016s
ok      github.com/cloudflare/cloudflared/metrics       0.028s
ok      github.com/cloudflare/cloudflared/orchestration 0.166s
ok      github.com/cloudflare/cloudflared/overwatch     0.004s
ok      github.com/cloudflare/cloudflared/packet        0.009s
ok      github.com/cloudflare/cloudflared/proxy 0.556s
ok      github.com/cloudflare/cloudflared/quic  0.592s
--- FAIL: TestBackoffGracePeriod (0.00s)
    backoffhandler_test.go:64: backoff failed after the grace period expired
FAIL
FAIL    github.com/cloudflare/cloudflared/retry 0.003s
FAIL
</pre>

kube-router
<pre>
copying path '/nix/store/cgnxj8l0wpsjl203r3zb0fpws992dhdf-kube-router-1.5.4-go-modules' from 'https://cache.nixos.org'...
copying path '/nix/store/i2gm5hvg7fqzb7s8hlk78zxv7xva0cqp-source' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/i2gm5hvg7fqzb7s8hlk78zxv7xva0cqp-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Building subPackage ./cmd/kube-router
Building subPackage ./pkg/cmd
Building subPackage ./pkg/controllers
Building subPackage ./pkg/controllers/netpol
Building subPackage ./pkg/controllers/proxy
Building subPackage ./pkg/controllers/routing
Building subPackage ./pkg/cri
Building subPackage ./pkg/healthcheck
Building subPackage ./pkg/metrics
Building subPackage ./pkg/options
Building subPackage ./pkg/utils
Building subPackage ./pkg/version
running tests
ok      github.com/cloudnativelabs/kube-router/cmd/kube-router  0.036s
ok      github.com/cloudnativelabs/kube-router/pkg/controllers  0.005s
ok      github.com/cloudnativelabs/kube-router/pkg/controllers/netpol   0.227s
ok      github.com/cloudnativelabs/kube-router/pkg/controllers/proxy    0.173s
I0601 22:54:55.824535   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
I0601 22:54:55.825018   32326 network_routes_controller.go:1053] Could not find BGP peer info for the node in the node annotations so skipping configuring peer.
time="2023-06-01T22:54:55Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
I0601 22:54:55.925673   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
I0601 22:54:55.925806   32326 network_routes_controller.go:1053] Could not find BGP peer info for the node in the node annotations so skipping configuring peer.
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
I0601 22:54:56.026928   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
I0601 22:54:56.128072   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
I0601 22:54:56.231052   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
I0601 22:54:56.332309   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
I0601 22:54:56.332364   32326 network_routes_controller.go:926] Found ASN for the node to be 100 from the node annotations
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Add a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.1" Topic=Peer
time="2023-06-01T22:54:56Z" level=info msg="Delete a peer configuration for:10.10.0.2" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::1]:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp4 0.0.0.0:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::]:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp4 0.0.0.0:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::]:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp4 0.0.0.0:10000: use of closed network connection" Topic=Peer
time="2023-06-01T22:54:56Z" level=warning msg="Failed to AcceptTCP" Error="accept tcp6 [::]:10000: use of closed network connection" Topic=Peer
--- FAIL: Test_advertiseClusterIPs (0.30s)
    --- FAIL: Test_advertiseClusterIPs/add_bgp_path_for_invalid_service_type (0.10s)
panic: runtime error: invalid memory address or nil pointer dereference [recovered]
        panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x126ed60]

goroutine 415 [running]:
testing.tRunner.func1.2({0x1479c40, 0x28dbac0})
        /nix/store/mr9xdga7g4r9wgfnsw2wb0mjh9h6qdx7-go-1.20.4/share/go/src/testing/testing.go:1526 +0x1c8
testing.tRunner.func1()
        /nix/store/mr9xdga7g4r9wgfnsw2wb0mjh9h6qdx7-go-1.20.4/share/go/src/testing/testing.go:1529 +0x364
panic({0x1479c40, 0x28dbac0})
        /nix/store/mr9xdga7g4r9wgfnsw2wb0mjh9h6qdx7-go-1.20.4/share/go/src/runtime/panic.go:884 +0x1f4
github.com/cloudnativelabs/kube-router/pkg/controllers/routing.Test_advertiseClusterIPs.func1(0x4000db4000)
        /build/source/pkg/controllers/routing/network_routes_controller_test.go:231 +0x4e0
testing.tRunner(0x4000db4000, 0x40005e1710)
        /nix/store/mr9xdga7g4r9wgfnsw2wb0mjh9h6qdx7-go-1.20.4/share/go/src/testing/testing.go:1576 +0x104
created by testing.(*T).Run
        /nix/store/mr9xdga7g4r9wgfnsw2wb0mjh9h6qdx7-go-1.20.4/share/go/src/testing/testing.go:1629 +0x370
FAIL    github.com/cloudnativelabs/kube-router/pkg/controllers/routing  0.950s
FAIL
</pre>
