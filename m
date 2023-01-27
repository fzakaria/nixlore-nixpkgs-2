From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Fri, 27 Jan 2023 02:15:57 +0000
Message-ID: <211951.c1405934794@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1405934794
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> either by respecting the Nix hardening flags

How's this?

```diff
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 647f2a2f7ad..ecdae2234ff 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -171,6 +171,10 @@ let
     configurePhase = args.configurePhase or ''
       runHook preConfigure
 
+      if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
+        export GOFLAGS="-buildmode=pie $GOFLAGS"
+      fi
+
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH="$TMPDIR/go"
       export GOPROXY=off

```

> setting the `-buildmode=pie` flag if none of the user-provided flags starts with `-buildmode`

Currently these are multiple ways of setting these and they are assembled during the buildPhase so it'll get dropped if the user mangles the flags for whatever reason or if the buildPhase is overridden.
