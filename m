From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Mon, 08 May 2023 13:11:28 +0000
Message-ID: <222717.c1538339313@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1538339313
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some more work, I don’t think any of the changes above are needed. I reworked the stdenv bootstrap to (re)build what it needs in stage 1. It may not even be necessary to include `rewrite-tbd` or `print-exports` on x86_64-darwin for newer SDKs, but I haven’t tried doing that (yet?).

Regarding the two bullets in the issue:

I also handle https://github.com/NixOS/nixpkgs/issues/166401 in the bootstrap. If the clang is bootstrap, it assumes the clang version is older than 12 and overrides the build flags. For clang in nixpkgs, it uses the flags defined in `platform.nix` unless your clang is 11, then it uses a compatible `cpu` definition.

I don’t think the changes to `nar.xz` will impact what I’m doing as long as the unpack scripts are updated accordingly. The reworked stdenv bootstrap tries to assume as little as possible about what it gets from bootstrap tools. The goal is to decouple from it, so bumps to LLVM don’t also require bumps to the bootstrap tools.
