From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable LLVM Clang C and C++ compiler version 11.1.0 is too old and is unsupported.
Date: Tue, 08 Aug 2023 00:30:16 +0000
Message-ID: <246964.c1668741710@nixpkgs.nixlore.dev>
In-Reply-To: <246964@nixpkgs.nixlore.dev>
References: <246964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1668741710
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darktable uses the default stdenv, which currently uses clang 11 on Darwin. The system clang isn’t used (which is actually clang 15 in spite of what the version number suggests). I expect you’ll need to use `llvmPackages_12.stdenv` in addition to `llvmPackages_12.openmp` to get it to build.

Note: There is work being done to update the clang in the stdenv to LLVM 16 (see #234710 for the tracking issue and #247066 for the update PR). Once the update PR is merged, I’d expect this issue to be resolved automatically. Unfortunately, I don’t know when that will happen. The failing eval is presumably a blocker (fixed by #247066).

Edit: It was pointed out on Matrix that there are some other issues building on Darwin even if you do use `llvmPackages_12.stdenv`, so that alone may not be enough.
