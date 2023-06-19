From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clang (aarch64-linux cross-compilation)
Date: Mon, 19 Jun 2023 09:43:04 +0000
Message-ID: <238432.c1596857259@nixpkgs.nixlore.dev>
In-Reply-To: <238432@nixpkgs.nixlore.dev>
References: <238432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238432#issuecomment-1596857259
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed solution:
Add
```
      "-DCLANG_TIDY_CONFUSABLE_CHARS_GEN=${buildLlvmTools.libclang.dev}/bin/clang-tidy-confusable-chars-gen"
      "-DCLANG_PSEUDO_GEN=${buildLlvmTools.libclang.dev}/bin/clang-pseudo-gen"
```
(this statement exists in clang 15.x
