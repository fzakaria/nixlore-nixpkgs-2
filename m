From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Fri, 14 Jul 2023 10:32:13 +0000
Message-ID: <243432.c1635660799@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1635660799
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the npm deps for `protoc-gen-es` fail to build:
```console
unpacking sources
unpacking source archive /nix/store/12md47d55g0an07msckkazlynw6y1fz4-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
DEBUG 1, out: "/nix/store/k7pzr462jply2x2mrjs9gg9ad1jpy8z1-protoc-gen-es-1.2.1-npm-deps"
Error: No such file or directory (os error 2)
```

I've added some logging to `prefetch-npm-deps` which can be seen in the output above:

https://github.com/NixOS/nixpkgs/blob/a226f103d3ed01e04c68d1a5f0aaf424722fcfcd/pkgs/build-support/node/fetch-npm-deps/src/main.rs#L259-L265

I've tried creating the `$out` directory before invoking `prefetch-npm-deps` or within `prefetch-npm-deps`, but then it'll get a different os error 2 during the consistency validation instead:
```console
Validating consistency between /build/source/package-lock.json and /nix/store/k75l3phibjdsqgnbwfgz7mfwrn6r8rhn-protoc-gen-es-1.2.1-npm-deps/package-lock.json
Error: IO error for operation on /nix/store/k75l3phibjdsqgnbwfgz7mfwrn6r8rhn-protoc-gen-es-1.2.1-npm-deps/_cacache/index-v5: No such file or directory (os error 2)

Caused by:
    No such file or directory (os error 2)
```

The build for `protoc-gen-connect-es` works fine, though, and I can't figure out why it fails for `protoc-gen-es`, especially since the setup is basically identical.
