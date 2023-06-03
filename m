From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Sat, 03 Jun 2023 13:32:09 +0000
Message-ID: <211117.c1574954905@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1574954905
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, here is the `strace` log seemingly related to the strange file name:
```
53319:[pid   221] openat(AT_FDCWD, "/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb", O_RDWR) = -1 EACCES (Permission denied)
53320:[pid   221] openat(AT_FDCWD, "/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb", O_RDONLY) = 79
53326:[pid   221] openat(AT_FDCWD, "/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb", O_RDONLY) = 80
53404:[pid   221] access("/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/Links/DataResource/FrontEnd/StyleSheets", F_OK <unfinished ...>
53407:[pid   221] access("/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/Links/DataResource/FrontEnd/StyleSheets/English/X/Linux-x86-64/\\.80\\:6170\\:6b63\\:7461\\:2f61\\:696c\\:6369\\:7953\\:6578\\:6369", R_OK) = -1 ENOENT (No such file or directory)
```
The Wolfram employee I contacted before told me the issue he reported internally had yet to receive a response. Earlier today, I wrote to Wolfram support asking questions about this issue. Hope there will be more information from them.
