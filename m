From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-binutils links llvm-diff to diff
Date: Mon, 20 Jul 2020 14:56:22 +0000
Message-ID: <93523.c661091591@nixpkgs.nixlore.dev>
In-Reply-To: <93523@nixpkgs.nixlore.dev>
References: <93523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93523#issuecomment-661091591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-)  The current code in `pkgs/development/compilers/llvm/*/bintools.nix` is:
```bash
   for prog in ${llvm}/bin/*; do
     ln -s $prog $out/bin/${prefix}$(echo $(basename $prog) | sed -e "s|llvm-||")
     # ...
```
