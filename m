From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 00:31:58 +0000
Message-ID: <242108.c1626388948@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#issuecomment-1626388948
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of the Darwin stdenv rework, the default assembler was switched to the clang one on x86_64-darwin. Before switching it back just for GCC, I’d like to look into what’s happening to see if it should be done in cctools-llvm instead (conditionally for older versions of LLVM). I didn’t encounter this issue in my testing, so the failure is a bit surprising.
