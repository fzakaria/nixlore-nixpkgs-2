From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken due to DMCA takedown
Date: Sat, 24 Oct 2020 06:40:57 +0000
Message-ID: <101496.c715799485@nixpkgs.nixlore.dev>
In-Reply-To: <101496@nixpkgs.nixlore.dev>
References: <101496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101496#issuecomment-715799485
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All source files are derivations. They are *special* in that they are fixed-output, so kind-of content-addressed.

All derivations that go through the org's hydra instance are cached in the cache.

So as long as the hash requested is the same, we have the intrinsic cache from it being content-addressed. Since we don't expected to see official updates on *that* repo until this all gets resolved, we still have a working source *for users using the official cache*.

So I'm doubting that `youtube-dl` is "broken", as asserted. Especially since we can see users installing it. There is nothing to do until we have news from upstream. Things will continue to work with Nixpkgs.

Don't believe me?

Make an inconsequential change and see it still building fine!

```diff
diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index e3b64939a0a..dea6512b2be 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
 
   postInstall = ''
     installShellCompletion youtube-dl.zsh
+
   '';
 
   # Requires network

```

**If** we had had open PRs updating the revision, then *they* would be broken.

The binary cache gives us quite a strong resiliency from upstreams being flaky or even going missing.

* * *

> **Note**: This is all about the *practical* side of Nixpkgs for end-users. Obviously it's best if we have an upstream to follow. But let's **NOT** act in a reactionary manner, and wait until upstream gives news about all this.
