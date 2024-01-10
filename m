From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Wed, 10 Jan 2024 01:26:52 +0000
Message-ID: <177129.c1884047300@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-1884047300
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this. The nixpkgs clang derivation already patches the source to switch from `lgcc_s` to `lgcc_eh` when `stdenv.hostPlatform.isMusl` is true. I'm not sure why it's looking at `hostPlatform` instead of `targetPlatform` though. Anyway, this would suggest that a potential fix (completely untested) is to do a similar patch when `!stdenv.targetPlatform.hasStaticLibraries` (or maybe `!gccForLibs.enableShared`, though right now clang doesn't know about that package). It could swap `lgcc_eh` with `lgcc`, which I guess would make it try to link against libgcc.a twice, but presumably that's harmless.
