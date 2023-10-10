From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 15:34:44 +0000
Message-ID: <251527.rc1352805161@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1352805161
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -39,36 +38,37 @@ in
> [...]
> +  nativeCheckInputs = [ binaryen ];
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ llvm clang.cc ]
>      ++ lib.optionals stdenv.isDarwin [ zlib ncurses libffi libxml2 xar ];
>  
> -  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform);
> +  # can't get tests to run on darwin: fatal error: 'fcntl.h' file not found
> +  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && stdenv.isLinux;

This can be fixed by the following small patch to TinyGo:

```diff
--- a/compileopts/config.go
+++ b/compileopts/config.go
@@ -269,6 +269,7 @@ func (c *Config) CFlags() []string {
                root := goenv.Get("TINYGOROOT")
                cflags = append(cflags,
                        "--sysroot="+filepath.Join(root, "lib/macos-minimal-sdk/src"),
+                       "-isystem", filepath.Join(root, "lib/macos-minimal-sdk/src/usr/include"), // necessary for Nix
                )
        case "picolibc":
                root := goenv.Get("TINYGOROOT")
```

Not sure why Nix Clang doesn't seem to use `--sysroot` include directories, but this is a workaround.
