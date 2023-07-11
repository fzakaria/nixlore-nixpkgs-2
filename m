From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 19:58:11 +0000
Message-ID: <236274.c1631431912@nixpkgs.nixlore.dev>
In-Reply-To: <236274@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#issuecomment-1631431912
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We kinda do need clang15Stdenv here. If we compile for HIP targets with clangStdenv, the amd bitcode files are built by llvm15 (and clangStdenv is using llvm11). If I use a normal clangStdenv, this fails to build for HIP.
Alternatively, I could go and conditionally use either the normal or the rocm version of clangStdenv.
