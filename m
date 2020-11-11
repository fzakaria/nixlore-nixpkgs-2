From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Wed, 11 Nov 2020 00:11:32 +0000
Message-ID: <103287.c725044561@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-725044561
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your patience on this!

Enabling debug info with separate debug the size is `134966120`
without enable debug, the size is `134965104`

grahamcofborg-eval-check-meta seems to fail but on a `text-cp437` package, It seems unrelated. Not sure what to do about it.

I tried checking for the debug output in the build derivation but couldn't find them.
Here is what I did
`nix show-derivation /nix/store/457pkf3vzv171fbchmdyik25whqbvw5k-postgresql-13.0.drv`

I got 
```
{
  "/nix/store/457pkf3vzv171fbchmdyik25whqbvw5k-postgresql-13.0.drv": {
    "outputs": {
      "doc": {
        "path": "/nix/store/9mb8s0f337a8d206izv503igw219l5l2-postgresql-13.0-doc"
      },
      "lib": {
        "path": "/nix/store/fcqi755d09f6c50zszs1kdsvw47yrx6i-postgresql-13.0-lib"
      },
      "man": {
        "path": "/nix/store/1m16nhn9hgx0hh0yyidl9kggr79887x2-postgresql-13.0-man"
      },
      "out": {
        "path": "/nix/store/q8d78fpjlvypkvx041vawvgx7iaxcnfn-postgresql-13.0"
      }
    },
    "inputSrcs": [
      "/nix/store/75a44m59dwpwwgm7pcwwh9hmlx17gq63-specify_pkglibdir_at_runtime.patch",
      "/nix/store/7s83qirx82lfwhym8zc4dnpi4hfbrd22-less-is-more-96.patch",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh",
      "/nix/store/jn9shys2nd8qjfsn4px8a9wky6askj8m-hardcode-pgxs-path-96.patch",
      "/nix/store/pwn3wii8whzpm3ffa6zxbwqm4rzha0hm-stabilize-timetz-dst.patch",
      "/nix/store/zpsqrnfpmmw840vr6xgsmynp6k4lk3ki-findstring.patch",
      "/nix/store/zv4waczq5k45138d2sdy7dyidas90lhh-disable-resolve_symlinks-94.patch"
    ],
    "inputDrvs": {
      "/nix/store/0lfv6bp3a81qrihjrvhkdrf0xk9s0vsg-postgresql-13.0.tar.bz2.drv": [
        "out"
      ],
      "/nix/store/37fzbqb4mh4vx1chandd4kndnm34x4a3-clang-wrapper-7.1.0.drv": [
        "out"
      ],
      "/nix/store/3dn8rqpb3g0kcnbhh8wgavkr6hx948q6-pkg-config-wrapper-0.29.2.drv": [
        "out"
      ],
      "/nix/store/3x4y5xjy65xnla0jgii6zj3h6bcq0nxs-hook.drv": [
        "out"
      ],
      "/nix/store/7dkd8lid6bc03szg05ba4x6qzrjf0sv5-tzdata-2020c.drv": [
        "out"
      ],
      "/nix/store/a21x6w6z0g219avypwg04kvfxg3cj03k-stdenv-darwin.drv": [
        "out"
      ],
      "/nix/store/b2m9j6gzwk5ady0irnqsnffq8r51p824-openssl-1.1.1h.drv": [
        "dev"
      ],
      "/nix/store/cjm5gliwkrmcwv4ar9wg33pb9a609vry-icu4c-67.1.drv": [
        "dev"
      ],
      "/nix/store/h84xz4538rywg84f8achwivrd6n13vw3-zlib-1.2.11.drv": [
        "dev"
      ],
      "/nix/store/jqk401vza112qy2fqnna1cnlc1ppmsx1-bash-4.4-p23.drv": [
        "out"
      ],
      "/nix/store/n73aas8i5ck59vp3d4j6mzwczqv3rs6l-readline-6.3p08.drv": [
        "dev"
      ],
      "/nix/store/rpzhcar4avfd84pxizbmhmbgiyf9h6dd-libxml2-2.9.10.drv": [
        "dev"
      ]
    },
    "platform": "x86_64-darwin",
    "builder": "/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash",
    "args": [
      "-e",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "env": {
      "LC_ALL": "C",
      "NIX_CFLAGS_COMPILE": "-I/nix/store/13csl9l1nzqfgnavx9hdilmxagp7nshg-libxml2-2.9.10-dev/include/libxml2",
      "__darwinAllowLocalNetworking": "",
      "__impureHostDeps": "/bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh",
      "__propagatedImpureHostDeps": "",
      "__propagatedSandboxProfile": "",
      "__sandboxProfile": "",
      "buildFlags": "world",
      "buildInputs": "/nix/store/mgzn96nia7i7mxg396rzr3ll5blgyl2a-zlib-1.2.11-dev /nix/store/m8qcqm15dqxlgyj42dgpnybrk7z6accn-readline-6.3p08-dev /nix/store/2h6clxlyr03ak65m4zb2nfc9q2sviq27-openssl-1.1.1h-dev /nix/store/13csl9l1nzqfgnavx9hdilmxagp7nshg-libxml2-2.9.10-dev /nix/store/asj54pn1fqjbwl4fz96g9pxs6qg01133-hook /nix/store/48zib55dydpj6nlmlzg39zy3fzzknf26-icu4c-67.1-dev",
      "builder": "/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash",
      "checkTarget": "check",
      "configureFlags": "--with-openssl --with-libxml --sysconfdir=/etc --libdir=$(lib)/lib --with-system-tzdata=/nix/store/j3qmi5zgc41i9c6hcrnkr7zqzilpa1lq-tzdata-2020c/share/zoneinfo --enable-debug  --with-uuid=e2fs --with-icu",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "disallowedReferences": "/nix/store/phsmyd540ip5hrn25wj303w8qir34hv0-clang-wrapper-7.1.0",
      "doCheck": "",
      "doInstallCheck": "",
      "doc": "/nix/store/9mb8s0f337a8d206izv503igw219l5l2-postgresql-13.0-doc",
      "enableParallelBuilding": "",
      "installTargets": "install-world",
      "lib": "/nix/store/fcqi755d09f6c50zszs1kdsvw47yrx6i-postgresql-13.0-lib",
      "man": "/nix/store/1m16nhn9hgx0hh0yyidl9kggr79887x2-postgresql-13.0-man",
      "name": "postgresql-13.0",
      "nativeBuildInputs": "/nix/store/rzkjabipvbk7wfqmfkahhlw3mplxyp0g-pkg-config-wrapper-0.29.2",
      "out": "/nix/store/q8d78fpjlvypkvx041vawvgx7iaxcnfn-postgresql-13.0",
      "outputs": "out lib doc man",
      "patches": "/nix/store/zv4waczq5k45138d2sdy7dyidas90lhh-disable-resolve_symlinks-94.patch /nix/store/7s83qirx82lfwhym8zc4dnpi4hfbrd22-less-is-more-96.patch /nix/store/jn9shys2nd8qjfsn4px8a9wky6askj8m-hardcode-pgxs-path-96.patch /nix/store/75a44m59dwpwwgm7pcwwh9hmlx17gq63-specify_pkglibdir_at_runtime.patch /nix/store/zpsqrnfpmmw840vr6xgsmynp6k4lk3ki-findstring.patch /nix/store/pwn3wii8whzpm3ffa6zxbwqm4rzha0hm-stabilize-timetz-dst.patch",
      "pname": "postgresql",
      "postConfigure": "# Hardcode the path to pgxs so pg_config returns the path in $out\nsubstituteInPlace \"src/common/config_info.c\" --replace HARDCODED_PGXS_PATH $out/lib\n",
      "postFixup": "",
      "postInstall": "moveToOutput \"lib/pgxs\" \"$out\" # looks strange, but not deleting it\nmoveToOutput \"lib/libpgcommon*.a\" \"$out\"\nmoveToOutput \"lib/libpgport*.a\" \"$out\"\nmoveToOutput \"lib/libecpg*\" \"$out\"\n\n# Prevent a retained dependency on gcc-wrapper.\nsubstituteInPlace \"$out/lib/pgxs/src/Makefile.global\" --replace /nix/store/phsmyd540ip5hrn25wj303w8qir34hv0-clang-wrapper-7.1.0/bin/ld ld\n\nif [ -z \"${dontDisableStatic:-}\" ]; then\n  # Remove static libraries in case dynamic are available.\n  for i in $out/lib/*.a $lib/lib/*.a; do\n    name=\"$(basename \"$i\")\"\n    ext=\".dylib\"\n    if [ -e \"$lib/lib/${name%.a}$ext\" ] || [ -e \"${i%.a}$ext\" ]; then\n      rm \"$i\"\n    fi\n  done\nfi\n",
      "preConfigure": "CC=cc",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "separateDebugInfo": "1",
      "setOutputFlags": "",
      "src": "/nix/store/sm2lbr1br9xnzrshzd89v55qyz6ankzz-postgresql-13.0.tar.bz2",
      "stdenv": "/nix/store/nssc5ppljv528hhihsbrj0gcjf4m0vgd-stdenv-darwin",
      "strictDeps": "",
      "system": "x86_64-darwin",
      "version": "13.0"
    }
  }
}
```

It shows `"separateDebugInfo": "1"` but I couldn't find the debug path like described in https://nixos.wiki/wiki/Debug_Symbols.
Perhaps I'm missing something?
