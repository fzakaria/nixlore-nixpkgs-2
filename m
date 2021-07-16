From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Fri, 16 Jul 2021 10:13:52 +0000
Message-ID: <130248.c881337661@nixpkgs.nixlore.dev>
In-Reply-To: <130248@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#issuecomment-881337661
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A mkvtoolnix-cli` fails on `x86_64-darwin` 11.4 with:

```bash
error: builder for '/nix/store/dvxi8wbmcp9v3axp50v31nfymj5csh6j-mkvtoolnix-59.0.0.drv' failed with exit code 77;
       last 10 log lines:
       > configuring
       > configure flags: --disable-static --prefix=/nix/store/2j2qs4jygb3xrnwgi640nkkinzklhaba-mkvtoolnix-59.0.0 --disable-debug --disable-precompiled-headers --disable-profiling --disable-static-qt --enable-optimization --with-boost-libdir=/nix/store/nxlxww8h5ghyh7p9mrfa3xnfkha96iif-boost-1.69.0/lib --with-docbook-xsl-root=/nix/store/d4vl9fn5k5qhk5g76mvljjj1qfnz30rh-docbook-xsl-nons-1.79.2/share/xml/docbook-xsl --with-gettext --disable-gui
       > checking build system type... x86_64-apple-darwin20.5.0
       > checking host system type... x86_64-apple-darwin20.5.0
       > checking target system type... x86_64-apple-darwin20.5.0
       > checking for gcc... clang
       > checking whether the C compiler works... no
       > configure: error: in `//private/tmp/nix-build-mkvtoolnix-59.0.0.drv-0/source':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
```
`nix-shell -A mkvtoolnix-cli --command 'clang --version'` strangely returns an old `clang v5`:
```
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/hqkgzvn87jmjgwr0my1qjck9h42lgwzk-clang-5.0.2/bin
```

while on master it returns `clang v7`:
```
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/628sc830ifbw5rhps1r4aa8lzw020j85-clang-7.1.0/bin
```
