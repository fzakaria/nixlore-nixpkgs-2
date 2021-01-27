From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Wed, 27 Jan 2021 22:23:18 +0000
Message-ID: <106984.c768618261@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768618261
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for my own sanity, I've confirmed that it is possible to build Bazel 4.0.0 from source on my laptop running macos 10.15.7.

```
mkdir -p /tmp/bazel_4 && \
cd /tmp/bazel_4 && \
wget https://github.com/bazelbuild/bazel/releases/download/4.0.0/bazel-4.0.0-dist.zip && \
unzip bazel-4.0.0-dist.zip && \
./compile.sh && \
/tmp/bazel_4/output/bazel version

...

Build successful! Binary is here: /tmp/bazel_4/output/bazel
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Build label: 4.0.0- (@non-git)
Build target: bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Wed Jan 27 22:25:06 2021 (1611786306)
Build timestamp: 1611786306
Build timestamp as int: 1611786306
```

That at least gives me some comfort that it should be possible to get it building as a nixpkg.
