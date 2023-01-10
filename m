From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Tue, 10 Jan 2023 20:40:39 +0000
Message-ID: <189582.c1377820649@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1377820649
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trap 'rm -f $output' EXIT HUP TERM
> echo "<sile>foo</sile>" | ./sile -o $output -
> /nix/store/1107b378q1cibxsx1m0i702495vc0qwh-poppler-utils-22.08.0/bin/pdfinfo $output | /nix/store/bxdsvykpcnh23a7f4dh5qgsks17ry4jl-gnugrep-3.7/bin/grep "SILE v0.14.3"
> SILE v0.14.3 (Lua 5.3)
> /nix/store/g7hazgag5h28hf8knkz2diyipriqnfig-lua-5.3.6/bin/lua: error loading module 'justenoughlibtexpdf' from file './justenoughlibtexpdf.so':
>         dlopen(./justenoughlibtexpdf.so, 6): Library not loaded: /nix/store/1aix8bcwgygyyllk8n8bnwak4qsqkpn0-sile-0.14.3/lib/libtexpdf.0.dylib
>   Referenced from: /private/tmp/nix-build-sile-0.14.3.drv-0/sile-0.14.3/justenoughlibtexpdf.so
>   Reason: image not found

This actually means that `./justenoughlibtexpdf.so` exists, but `/nix/store/1aix8bcwgygyyllk8n8bnwak4qsqkpn0-sile-0.14.3/lib/libtexpdf.0.dylib` doesn't. The latter is simply due to the fact that `installPhase` is after `checkPhase`, so dealing with `preCheck` is a no-go. Opened #210096 for migrating to `installCheckPhase`.

A simpler solution would be, of course, to disable the tests on darwin. I have tested the binaries and they work perfectly.
