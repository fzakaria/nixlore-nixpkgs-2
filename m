From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Thu, 22 Oct 2020 20:08:24 +0000
Message-ID: <98983.c714732429@nixpkgs.nixlore.dev>
In-Reply-To: <98983@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#issuecomment-714732429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry to hijack the thread a bit but I've tried to upgrade to 1.2.0 in an overlay
```
  bazel-remote = super.bazel-remote.overrideAttrs(oa: rec {
    version = "1.2.0";
    name = "bazel-remote-1.2.0";
    # oa
    nativeBuildInputs = oa.nativeBuildInputs ++ [ self.python ];
    src = self.fetchFromGitHub {
      owner = "buchgr";
      repo = "bazel-remote";
      rev = "v${version}";
      sha256 = "1ycffgm5p4xx7dnx2k1bfalwn0s1468849601s4x7fbwmnyp8sjz";
    };
    # bazel deps are a derivation themselves
    deps = oa.deps.overrideAttrs(depsOa: {
      name = "${name}-deps.tar.gz";

      nativeBuildInputs = depsOa.nativeBuildInputs ++ [ self.python ];
      outputHash =   "sha256-cY9WyrnvGhY0wphC3v6JUvFf7BpnMgJ6dy5HOsCq7tQ=";
    });
    # patches = oa.patches ++ [ ./bazel-remote/force-download.patch ];
  });
```
but when running it I get
```
^M^MLoading: 0 packages loaded
    Fetching @pip_deps; fetching 7s
^M^MLoading: 0 packages loaded
    Fetching @pip_deps; fetching 8s
^M^MINFO: Repository pip_deps instantiated at:
  no stack (--record_rule_instantiation_callstack not enabled)
Repository rule pip_import defined at:
  /build/output/external/rules_python/python/pip.bzl:42:29: in <toplevel>
Loading: 0 packages loaded
    Fetching @pip_deps; fetching 8s
^M^MERROR: An error occurred during the fetch of repository 'pip_deps':
   pip_import failed: Collecting six==1.11.0 (from -r /build/output/external/io_bazel_rules_docker/repositories/requirements-pip.txt (line 2))
 (  Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff698d2d0>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
  Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff698d610>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
  Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff698d790>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
  Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff698d910>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
  Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.VerifiedHTTPSConnection object at 0x7ffff698da90>: Failed to establish a new connection: [Errno -2] Name or service not known',)': /simple/six/
  Could not find a version that satisfies the requirement six==1.11.0 (from -r /build/output/external/io_bazel_rules_docker/repositories/requirements-pip.txt (line 2)) (from versions: )
No matching distribution found for six==1.11.0 (from -r /build/output/external/io_bazel_rules_docker/repositories/requirements-pip.txt (line 2))
```
and I have no idea why. I tried callPackage on your default.nix and the build went fine. My overlay uses the same buildBazelPackage implementation and all I dont know what I am missing.

Feel free to ignore the question though, it's just that I dont get it :/
