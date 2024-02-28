From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some `libc++abi` symbols are missing with LLVM12+'s `stdenv` on Darwin
Date: Wed, 28 Feb 2024 12:00:26 +0000
Message-ID: <166205.c1968833417@nixpkgs.nixlore.dev>
In-Reply-To: <166205@nixpkgs.nixlore.dev>
References: <166205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166205#issuecomment-1968833417
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some path to a default fix for this problem? From the above, there are a lot of workarounds being exported (which we apply internally), but there's no direct proposal for an override fix (adding the same override to ld-wrapper?).


- https://github.com/NixOS/nixpkgs/pull/292043 updates the build to fix this for llvm15,16,17,etc. the fix is to merge libcxx & libcxxabi and build together as the standalone build is not supported. https://github.com/NixOS/nixpkgs/pull/282624 also fixes the issue by patching the llvm build, but since the patches were not going to be accepted upstream that change was abandoned.

the change still needs to go through the review processes.
