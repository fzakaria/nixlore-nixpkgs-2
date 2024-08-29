From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Thu, 29 Aug 2024 11:55:10 +0000
Message-ID: <245379.c2317435854@nixpkgs.nixlore.dev>
In-Reply-To: <245379@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#issuecomment-2317435854
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we always build with clang, and then just move qdoc to the devtools output?

`qdoc` and `lupdate` are already in the `dev` output because they're build-time tools.

> May introduce unnecessary run-time dependencies for some applications [eg.](https://github.com/NixOS/nixpkgs/issues/239487),
Even if move qdoc to the devtools , lupdate will still depend on libclang because the clang-based C++ parser is enabled.

The `bin` output (which on Qt5 has the `libqquickwidget.so` the linked issue mentions, whether we should expose it like that is another issue I guess) has no dependency on the `dev` output or LLVM. I think this was only an issue on Qt6, where `qttools` isn't split into outputs anymore.

Example, by enabling `withClang` and looking at a package with `qttools` in `buildInputs` (not sure if that's really correct, but again besides the point):
![image](https://github.com/user-attachments/assets/ca7790e9-34b7-4f78-a98b-48cbb312bbdc)

So is it fine to just enable this?
