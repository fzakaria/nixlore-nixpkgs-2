From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: retry parallel building
Date: Thu, 14 Apr 2022 16:42:21 +0000
Message-ID: <159646.c1099389846@nixpkgs.nixlore.dev>
In-Reply-To: <159646@nixpkgs.nixlore.dev>
References: <159646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159646#issuecomment-1099389846
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke the build on my machine (8 cores), with the exact same error as before:
```
       > src/lexer.l:36:10: fatal error: parser.hxx: No such file or directory
       >    36 | #include "parser.hxx"
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:6097: objects/objects/lexer.o] Error 1
       For full logs, run 'nix log /nix/store/wmi67k14njql7lhl4r75rhmdar518znb-openscad-2021.01.drv'.
```

I think this should be reverted back to non-parallel builds until a proper fix is in place. I've already done this in my local tree.
