From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coredns: allow adding external plugins
Date: Sun, 11 Dec 2022 16:49:08 +0000
Message-ID: <205649.patch.25253054e5f0@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649/commits/25253054e5f09244c21a71e2a59c001c99898a06
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves https://github.com/NixOS/nixpkgs/issues/146603

Usage:
```
coredns-fanout = pkgs.coredns.override {
  externalPlugins = ["fanout"];
  vendorSha256 = "<sha>";
};
```

Practically speaking, it's not possible to know `vendorSha256` ahead of
time in this case. Just set it to `vendorSha256 = "";`. The build will
fail, but it will tell you the necessary sha256

This is not elegant, but I haven't found a better way to do it. In case
you want to try solving this puzzle yourself, here's a rundown of what
needs to be done:

1. Plugins should be appended to `plugin.cfg` in the source files
2. They should be downloaded via `go get`
3. Sources should be updated with `go generate`

I'm not sure how to do it better, since point 2 requires us to have
internet access, which is only possible if we use fixed-output
derivations (which is what buildGoModule does already), but that would
mean we'd have to do the weird dance with `vendorSha256`

The weird dance is needed because of https://github.com/NixOS/nixpkgs/issues/86349
---
 pkgs/servers/dns/coredns/default.nix          | 39 ++++++++++++++++++-
 pkgs/servers/dns/coredns/external-plugins.nix | 34 ++++++++++++++++
 2 files changed, 71 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/servers/dns/coredns/external-plugins.nix

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index 10cc86e00fff..365d1fe4ffdf 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -2,9 +2,17 @@
 , stdenv
 , buildGoModule
 , fetchFromGitHub
+, externalPlugins ? []
+, vendorSha256 ? "sha256-3wa2x/dOmbosnKq9kcxAIny+3VG8t65FCEEu7VhImjU="
 }:
 
-buildGoModule rec {
+let
+  availableExternalPlugins = import ./external-plugins.nix;
+  generatePluginEntry = name: src: "${name}:${src}";
+  getPlugin = name: generatePluginEntry name availableExternalPlugins."${name}";
+  attrsToPlugins = attrs: builtins.map (x: getPlugin x) attrs;
+  attrsToSources = attrs: builtins.map (x: availableExternalPlugins."${x}") attrs;
+in buildGoModule rec {
   pname = "coredns";
   version = "1.10.0";
 
@@ -15,7 +23,34 @@ buildGoModule rec {
     sha256 = "sha256-Kb4nkxuyZHJT5dqFSkqReFkN8q1uYm7wbhSIiLd8Hck=";
   };
 
-  vendorSha256 = "sha256-nyMeKmGoypDrpZHYHGjhRnjgC3tbOX/dlj96pnXrdLE=";
+  inherit vendorSha256;
+
+  # Override the go-modules fetcher derivation to fetch plugins
+  modBuildPhase = ''
+    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
+    for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
+    go generate
+  '';
+
+  # Copy over the lockfiles as well, because the source
+  # doesn't contain it. The fixed-output derivation is
+  # probably not reproducible anyway.
+  modInstallPhase = ''
+    mv -t vendor go.mod go.sum plugin.cfg
+    cp -r --reflink=auto vendor "$out"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    chmod -R u+w vendor
+    mv -t . vendor/go.{mod,sum} vendor/plugin.cfg
+
+    go generate
+    go install
+
+    runHook postBuild
+  '';
 
   postPatch = ''
     substituteInPlace test/file_cname_proxy_test.go \
diff --git a/pkgs/servers/dns/coredns/external-plugins.nix b/pkgs/servers/dns/coredns/external-plugins.nix
new file mode 100644
index 000000000000..6047ce062039
--- /dev/null
+++ b/pkgs/servers/dns/coredns/external-plugins.nix
@@ -0,0 +1,34 @@
+{
+  finalize = "github.com/tmeckel/coredns-finalizer";
+  kubenodes = "github.com/infobloxopen/kubenodes";
+  multicluster = "github.com/coredns/multicluster";
+  ebpf = "github.com/InfobloxOpen/ebpf";
+  rrl = "github.com/coredns/rrl";
+  mysql = "github.com/cloud66-oss/coredns_mysql";
+  warnlist = "github.com/giantswarm/coredns-warnlist-plugin";
+  git = "github.com/miekg/coredns-git";
+  alternate = "github.com/coredns/alternate";
+  k8s_dns_chaos = "github.com/chaos-mesh/k8s_dns_chaos";
+  records = "github.com/coredns/records";
+  k8s_gateway = "github.com/ori-edge/k8s_gateway";
+  netbox = "github.com/oz123/coredns-netbox-plugin";
+  mdns = "github.com/openshift/coredns-mdns";
+  wgsd = "github.com/jwhited/wgsd";
+  alias = "github.com/serverwentdown/alias";
+  fanout = "github.com/networkservicemesh/fanout";
+  lighthouse = "github.com/submariner-io/lighthouse/tree/master/plugin/lighthouse";
+  idetcd = "github.com/jiachengxu/idetcd";
+  gravwell = "github.com/gravwell/coredns";
+  amazondns = "github.com/wadahiro/coredns-amazondns";
+  kubernetai = "github.com/coredns/kubernetai";
+  redisc = "github.com/miekg/redis";
+  unbound = "github.com/coredns/unbound";
+  dump = "github.com/miekg/dump";
+  pdsql = "github.com/wenerme/coredns-pdsql";
+  ipin = "github.com/wenerme/coredns-ipin";
+  redis = "github.com/hawell/redis";
+  demo = "github.com/coredns/demo";
+  example = "github.com/coredns/example";
+  ens = "github.com/wealdtech/coredns-ens";
+  ipecho = "github.com/Eun/coredns-ipecho";
+}
