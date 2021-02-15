From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Mon, 15 Feb 2021 07:51:42 +0000
Message-ID: <113122.c779025075@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-779025075
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the useLLVM fix explains it. The error I was getting was during gcc build - pkgsCross.aarch64-android-prebuilt.stdenv.cc is the cross compiler to android targets, but it was trying to build a GCC stdenv. That last commit fixes it and I'm able to build zlib and more now, thanks!
