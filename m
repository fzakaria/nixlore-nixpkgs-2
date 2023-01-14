From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Sat, 14 Jan 2023 23:50:13 +0000
Message-ID: <189504.c1382966535@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1382966535
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we need [qt-clang](https://code.qt.io/cgit/clang/llvm-project.git/)?

Generally no, this is mostly a mirror. Though for any given release Qt will often have cherry-picked some specific  fixes they felt were worth it, or that they have prosed but weren't merged yet. But it tends to be more in the scope of plus or minus fixes than being a major fork.

e.g. https://code.qt.io/cgit/clang/llvm-project.git/log/?h=release_15.0.0-based  diverges after 
llvm/llvm-project@4ba6a9c9f65bbc8bd06e3652cb20fd4dfc846137, taking 3 more patches that missed upstream's [release/15.x](https://github.com/llvm/llvm-project/compare/release/15.x)
- https://code.qt.io/cgit/clang/llvm-project.git/commit/?h=release_15.0.0-based&id=a6ac41d93949610423bd04c2aae9f4e0dadbe0b9
  only really important on windows, since an opened file handle does not block deletion/overwrite on linux.
- https://code.qt.io/cgit/clang/llvm-project.git/commit/?h=release_15.0.0-based&id=5beadd4ba7929a8b94df8c99c621063de9bccd10
  workaround for building clang separately (against a system-installed rest of llvm). So (if I understand it correctly) only important if you are building a separate clang, but not a itself a reason to do so.
- https://code.qt.io/cgit/clang/llvm-project.git/commit/?h=release_15.0.0-based&id=218224bce00c69b6f8a396e681c51256fc6f1b99
  probably the most relevant, it's a fairly-stale upstream proposal https://reviews.llvm.org/D53072 that Qt Creator has been carrying around for some time. Changes the behavior of clang-format, but shouldn't make or break the whole IDE.

> do we need [clazy](https://code.qt.io/cgit/clang/clazy.git/)?

clazy is certainly a useful static analysis tool in Qt/KDE code. But it's should be more an additional nice-to-have than a blocker for updating qtcreator.
