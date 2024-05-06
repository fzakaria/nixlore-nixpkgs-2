From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt-5 should not depend on llvmPackages_5 (?)
Date: Mon, 06 May 2024 16:15:14 +0000
Message-ID: <151874.c2096419928@nixpkgs.nixlore.dev>
In-Reply-To: <151874@nixpkgs.nixlore.dev>
References: <151874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151874#issuecomment-2096419928
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @SuperSamus points out in the linked PR #151903, this can be closed. It still transitively depends on multiple LLVMs for qt5.full, which is qt512.full AFAICT. Specifically 13.0.1, 15.0.7, 16.0.6 and 17.0.6. LLVM 16 is Darwin stdenv currently and I believe 17.0.6 is due to rustc.

Not sure it's worth digging into why there's so many but this particular issue was resolved by #151903.
