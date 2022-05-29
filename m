From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: argocd-autopilot: FATAL failed to build bootstrap manifests: failed running kustomization
Date: Sun, 29 May 2022 02:21:20 +0000
Message-ID: <174782.c1140362907@nixpkgs.nixlore.dev>
In-Reply-To: <174782@nixpkgs.nixlore.dev>
References: <174782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174782#issuecomment-1140362907
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a small typo, will test it.

```
@@ -24,7 +24,7 @@ buildGoModule rec {
       "-X ${package_url}.version=${src.rev}"
       "-X ${package_url}.buildDate=unknown"
       "-X ${package_url}.gitCommit=${src.rev}"
-      "-X ${package_url}.installationManifestURL=github.com/argoproj-labs/argocd-autopilot/manifests/base?ref=${src.rev}"
+      "-X ${package_url}.installationManifestsURL=github.com/argoproj-labs/argocd-autopilot/manifests/base?ref=${src.rev}"
       "-X ${package_url}.installationManifestsNamespacedURL=github.com/argoproj-labs/argocd-autopilot/manifests/insecure?ref=${src.rev}"
     ];
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
https://github.com/argoproj-labs/argocd-autopilot/blame/main/hack/build.sh
https://github.com/argoproj-labs/argocd-autopilot/blob/main/Makefile
