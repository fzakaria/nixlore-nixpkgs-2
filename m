From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Mon, 27 Mar 2023 12:57:36 +0000
Message-ID: <223254.c1485066637@nixpkgs.nixlore.dev>
In-Reply-To: <223254@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#issuecomment-1485066637
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the main thing we need from their prebuilt is a patch for clang-format. According to the QtCreator readme:
```
The ClangFormat plugin depends on the additional patch

    https://code.qt.io/cgit/clang/llvm-project.git/commit/?h=release_130-based&id=42879d1f355fde391ef46b96a659afeb4ad7814a

While the plugin builds without it, it might not be fully functional.

Note that the plugin is disabled by default.
```

If we want to enable the plugin we would need a way to introduce this patch to clang (inherit clang and add the patch in QTC derivation or make a full new derivation?).

Either way, it doesn't effect the usage of clazy or clang-tools for real-time analysis.
