From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sun, 14 Feb 2021 15:06:23 +0000
Message-ID: <113122.c778790600@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-778790600
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open questions are:
1. one of the packages i attempted to cross-build, protobuf, used the __android_log_write function, but did not link the liblog.so library. Is this common practice? should we ALWAYS link liblog? or is this a bug in the package?
2. A lot of packages (especially libtool ones) fail to generate shared objects when cross compiling with my environment. For example protobufc and attr.
3. When a library is linked which depends on e.g. libm, or something, the application will not link unless -lm is added to the LDFLAGS. Should transient dynamic linkage be handled at dynamic-link time, rather than at 'compile link' time? 
4. when a package has nativeBuildInputs like python, (see for e.g. nanopb) the environment tries to cross-build python (and a shitload of other things). Surely it should be possible to specify (in the package?) which dependencies are HOST and which are TARGET? There should be a standard way to do this to make packages more cross-compilable...
