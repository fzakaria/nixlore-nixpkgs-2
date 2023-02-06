From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Mon, 06 Feb 2023 03:14:09 +0000
Message-ID: <214797.c1418443573@nixpkgs.nixlore.dev>
In-Reply-To: <214797@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#issuecomment-1418443573
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could repro it locally, notice the difference between the linting binary built outside of nixpkgs and inside nixpkgs:

Outside:
```
> otool -L bazel-bin/verilog/tools/lint/verible-verilog-lint
bazel-bin/verilog/tools/lint/verible-verilog-lint:
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1300.23.0)
	/System/Library/Frameworks/Foundation.framework/Versions/C/Foundation (compatibility version 300.0.0, current version 1858.112.0)
	/usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1311.100.3)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1858.112.0)
```

Inside:
```
bazel-out/host/bin/verilog/tools/lint/verible-verilog-lint:
	/nix/store/q4ipnw0nq98dff6xli2wv0w7wag49a8q-libcxx-11.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```

It looks like it's missing a couple of libraries that the default toolchain links to automatically, but the nixpkgs one doesn't.
