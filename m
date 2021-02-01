From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Mon, 01 Feb 2021 00:44:05 +0000
Message-ID: <106984.c770486822@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770486822
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for patching it, this https://github.com/divanorama/nixpkgs/pull/1/files may do it.

🎉  That has got it working locally for me @divanorama (with one *large* caveat)

```
/nix/store/x23wyhsyh254wk2lmkp14bqacq2hwwj1-bazel-4.0.0

~/repos/nixpkgs bazel_4_darwin* 7m 10s
❯
  /nix/store/x23wyhsyh254wk2lmkp14bqacq2hwwj1-bazel-4.0.0/bin/bazel version
Extracting Bazel installation...
Build label: 4.0.0- (@non-git)
Build target: bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Jan 1 00:00:00 1980 (315532800)
Build timestamp: 315532800
Build timestamp as int: 315532800
```

Caveat:
I still need to include this change https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770278247 to the bintools-wrapper to make this work on my macos 10.15.7 (Catalina) machine.

Can you ask your friend with Big Sur to see if it works without the patch?

So I think we are close, but I still think this `bintools-wrapper` change needs some assistance to understand why it was made and why reverting it is necessary to allow this nixpkg to build successfully on Catalina.
