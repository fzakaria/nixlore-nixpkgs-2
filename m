From: "taiki-e" <taiki-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Sun, 29 Jan 2023 05:09:18 +0000
Message-ID: <197478.c1407563756@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1407563756
X-GitHub-Login: taiki-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @taiki-e Do you happen to have any idea what could be up here, by chance? Thank you!

What version of Cargo/rustc/LLVM is used in the test? Specifying an incompatible version of LLVM in LLVM_COV/LLVM_PROPDATA may result in failure to generate coverage.

(Older LLVM may work, but it is recommended to use the LLVM version that is the same as the one displayed by `rustc -vV`.  Neither rustc nor cargo-llvm-cov has done much testing for compatibility with older LLVM...)
