From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlib` build failure on x86_64-linux as of `e10c716e`
Date: Thu, 14 Apr 2022 20:05:07 +0000
Message-ID: <168570.c1099578058@nixpkgs.nixlore.dev>
In-Reply-To: <168570@nixpkgs.nixlore.dev>
References: <168570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168570#issuecomment-1099578058
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: failure is 
```
fixed output derivation was built for a different bazel version
     got: bazel-5.0.0
expected: bazel-5.1.1
error: builder for '/nix/store/kw1zwh7mbzyz32igks2wz90i1jnq0iv2-bazel-build-jaxlib-0.3.0.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/bvcim1k1wymb6wnwvr6hp1rn4b8cxy1c-source
       > source root is source
       > patching sources
       > configuring
       > fixed output derivation was built for a different bazel version
       >      got: bazel-5.0.0
       > expected: bazel-5.1.1
       For full logs, run 'nix log /nix/store/kw1zwh7mbzyz32igks2wz90i1jnq0iv2-bazel-build-jaxlib-0.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/3n94xyf4jvsz9ikzldqsk4r44z8dqcqm-python3.9-jaxlib-0.3.0.drv' failed to build
```
caused by https://github.com/NixOS/nixpkgs/pull/168476.
