From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs manual: add an alternative example in stdenv-separateDebugInfo
Date: Thu, 28 Sep 2023 17:13:32 +0000
Message-ID: <257861.rc1340455561@nixpkgs.nixlore.dev>
In-Reply-To: <257861.patch.fdf85e35662b@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev> <257861.patch.fdf85e35662b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861#discussion_r1340455561
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -991,13 +991,45 @@ Hook executed at the end of the fixup phase.
> 
>  If set to `true`, the standard environment will enable debug information in C/C++ builds. After installation, the debug information will be separated from the executables and stored in the output named `debug`. (This output is enabled automatically; you don’t need to set the `outputs` attribute explicitly.) To be precise, the debug information is stored in `debug/lib/debug/.build-id/XX/YYYY…`, where \<XXYYYY…\> is the \<build ID\> of the binary — a SHA-1 hash of the contents of the binary. Debuggers like GDB use the build ID to look up the separated debug information.
> 
> -For example, with GDB, you can add
> +For example, to make GDB able to find debug information for the `socat` package and its dependencies, you can use the following
> +`shell.nix`:

We have this really cool example admonition that will make it stand out!

```suggestion
:::{.example #ex-gdb-debug-symbols-socat}

# Enable debug symbols for use with GDB

To make GDB find debug information for the `socat` package and its dependencies, you can use the following shell.nix`:
```
