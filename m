From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Wed, 02 Mar 2022 10:35:30 +0000
Message-ID: <158076.c1056771307@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1056771307
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my last attempt - I think that's the one failing with bash. https://github.com/NixOS/nixpkgs/commit/0268ec4108ee1a4467031b150e9289ea71f81e88

I can't remember what was added why by now, so changes like `stdenv = llvmPackages.libcxxStdenv;` may be irrelevant.

`v8_enable_system_instrumentation=false` is definitely needed to work around the original issue of `signpost` not being available. (unless you can fix the libsystem issue as well)

`llvmCcAndBintools = symlinkJoin...` is for lld/clang not found in the path.
