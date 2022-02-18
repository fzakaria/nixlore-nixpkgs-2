From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.1075 -> 1.10.3.1082
Date: Fri, 18 Feb 2022 18:55:49 +0000
Message-ID: <160728.c1045014047@nixpkgs.nixlore.dev>
In-Reply-To: <160728@nixpkgs.nixlore.dev>
References: <160728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160728#issuecomment-1045014047
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on this branch:

```
$ nix-build $NIXPKGS -A lumo
...
#'user/process-caches
Building production bundle...
Circular dependency: src/js/cljs.js -> src/js/repl.js -> src/js/cljs.js
Circular dependency: src/js/cli.js -> src/js/cljs.js -> src/js/repl.js -> src/js/socketRepl.js -> src/js/cli.js
Circular dependency: src/js/repl.js -> src/js/socketRepl.js -> src/js/repl.js
Circular dependency: src/js/cljs.js -> src/js/repl.js -> src/js/socketRepl.js -> src/js/cljs.js
----> framework => node
----> using provided bundle target/bundle.min.js since noBundle is true
----> monkey patch /private/tmp/nix-build-lumo-1.10.1.drv-1/lumo/tmp/node/11.13.0/node.gyp
----> monkey patch /private/tmp/nix-build-lumo-1.10.1.drv-1/lumo/tmp/node/11.13.0/src/node.cc
----> monkey patching configure file
----> monkey patch /private/tmp/nix-build-lumo-1.10.1.drv-1/lumo/tmp/node/11.13.0/configure.py
----> monkey patch /private/tmp/nix-build-lumo-1.10.1.drv-1/lumo/tmp/node/11.13.0/lib/internal/bootstrap/node.js
----> using the after 0.12.5 method of ignoring flags.
----> using the after 5.5.0 method of ignoring flags.
....> ERROR: Failed to find a way to patch node.cc to ignoreFlags
----> startLine = -1 | endLine = -2
----> patched node.cc
----> make
ERROR: Did not find a new enough assembler, install one or build with
       --openssl-no-asm.
       Please refer to BUILDING.md
Missing or stale config.gypi, please run ./configure
make: *** [Makefile:134: config.gypi] Error 1
....> ERROR: The release executable has not been generated. This indicates a failure in the build process. There is likely additional information above.
error: builder for '/nix/store/vrzj86qhh1q52jn6wfidizn46rqpn37q-lumo-1.10.1.drv' failed with exit code 1;
       last 10 log lines:
       > ....> ERROR: Failed to find a way to patch node.cc to ignoreFlags
       > ----> startLine = -1 | endLine = -2
       > ----> patched node.cc
       > ----> make
       > ERROR: Did not find a new enough assembler, install one or build with
       >        --openssl-no-asm.
       >        Please refer to BUILDING.md
       > Missing or stale config.gypi, please run ./configure
       > make: *** [Makefile:134: config.gypi] Error 1
       > ....> ERROR: The release executable has not been generated. This indicates a failure in the build process. There is likely additional information above.
       For full logs, run 'nix log /nix/store/vrzj86qhh1q52jn6wfidizn46rqpn37q-lumo-1.10.1.drv'.
```

The same issue happens for me when I build on master, so I don't think it's related to the version bump -- possibly a Monterey issue?
