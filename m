From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 07 Feb 2022 05:47:01 +0000
Message-ID: <158076.c1031096663@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1031096663
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more research info:
- you can add `"v8_enable_system_instrumentation=false"` to disable the feature requiring `signpost.h` during compilation
- the next failure in that case becomes not being able to find `llvm-ar` which is expected in `clang_base_path="${stdenv.cc}"`
- if you change that to `${llvmPackages.bintools}` then the compiler can't be found
- setting the `AR` environment variable to the `llvm-ar` path doesn't seem to do anything

The build system of v8 doesn't seem to have a way to specify two base paths (one for clang / clang++ and one for llvm-ar), and nixpkgs has those in separate places.
