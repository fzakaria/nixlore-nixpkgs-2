From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Tue, 04 Apr 2023 17:24:44 +0000
Message-ID: <223282.c1496338698@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1496338698
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to introduce `lld` as default linker for the `llvmPackages_16.stdenv` as part of this? The LLVM stdenv has been unusable since like forever because LLVM-based projects expect lld (bitcode linking, thinLTO, different flags supported) and often won't build with other linkers. Workarounds exist, but it just seems so pointless to not have that stdenv use lld by default.

- https://github.com/NixOS/nixpkgs/issues/142901
- https://github.com/NixOS/nixpkgs/issues/213144
- https://github.com/NixOS/nixpkgs/issues/214524
