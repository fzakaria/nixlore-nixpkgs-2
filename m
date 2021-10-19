From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable enableUnifiedCgroupHierarchy
Date: Tue, 19 Oct 2021 19:23:12 +0000
Message-ID: <134365.c947036468@nixpkgs.nixlore.dev>
In-Reply-To: <134365@nixpkgs.nixlore.dev>
References: <134365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134365#issuecomment-947036468
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this works for me with having either Docker or containerd as a backend:
```diff
diff --git c/nixos/modules/services/cluster/k3s/default.nix w/nixos/modules/services/cluster/k3s/default.nix
index 50b6780bbe6..5b50e5aad07 100644
--- c/nixos/modules/services/cluster/k3s/default.nix
+++ w/nixos/modules/services/cluster/k3s/default.nix
@@ -92,10 +92,6 @@ in
       enable = mkDefault true;
     };
 
-    # TODO: disable this once k3s supports cgroupsv2, either by docker
-    # supporting it, or their bundled containerd
-    systemd.enableUnifiedCgroupHierarchy = false;
-
     environment.systemPackages = [ config.services.k3s.package ];
 
     systemd.services.k3s = {
@@ -119,6 +115,7 @@ in
           [
             "${cfg.package}/bin/k3s ${cfg.role}"
           ] ++ (optional cfg.docker "--docker")
+          ++ (optional (cfg.docker && config.systemd.enableUnifiedCgroupHierarchy) "--kubelet-arg cgroup-driver=systemd")
           ++ (optional cfg.disableAgent "--disable-agent")
           ++ (optional (cfg.serverAddr != "") "--server ${cfg.serverAddr}")
           ++ (optional (cfg.token != "") "--token ${cfg.token}")
```
