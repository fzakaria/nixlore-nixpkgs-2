From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kubernetes
Date: Sat, 08 Jan 2022 06:33:34 +0000
Message-ID: <153951.c1007896251@nixpkgs.nixlore.dev>
In-Reply-To: <153951@nixpkgs.nixlore.dev>
References: <153951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153951#issuecomment-1007896251
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is an alternative fix that's much more contained:
```patch
diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 00d572a5098..bed5fd9d9fc 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -5,7 +5,7 @@ with lib;
 let
   top = config.services.kubernetes;
   cfg = top.pki;
-  klib = options.services.kubernetes.lib;
+  klib = options.services.kubernetes.lib.default;
 
   csrCA = pkgs.writeText "kube-pki-cacert-csr.json" (builtins.toJSON {
     key = {
```

@zowoq both this PR and the patch alone on master fix the test. which one is preferrable to you? (we'd prefer the small patch fwiw)
