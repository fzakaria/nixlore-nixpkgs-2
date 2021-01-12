From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-format from clang overrides clang-format from clang-tools on macOS
Date: Tue, 12 Jan 2021 14:41:47 +0000
Message-ID: <109116.c758701274@nixpkgs.nixlore.dev>
In-Reply-To: <109116@nixpkgs.nixlore.dev>
References: <109116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109116#issuecomment-758701274
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nix-shell -p` will intentionally include the compiler from `stdenv`: https://github.com/NixOS/nix/blob/a93916b1905cd7b968e92cd94a3e4a595bff2e0f/src/nix-build/nix-build.cc#L266-L270
A workaround for this would be write a shell.nix or use `-E` and ask for `stdenvNoCC`:
```
# nix-shell --pure -p clang-tools which --run "which clang-format"
/nix/store/y560ky7gjz05zsfr3sjx139hzkih9xad-clang-7.1.0/bin/clang-format
# nix-shell --pure -E '(with import <nixpkgs> {}; runCommandNoCC "shell" { buildInputs = [ clang-tools which ]; }) ""' --run "which clang-format"
/nix/store/61c4ll3a7sakb8l8nc7899wgy1cwv18i-clang-tools-11.0.0/bin/clang-format
```
The `nix shell` command from the new interface currently doesn't have this problem:
```
# nix shell nixpkgs#{clang-tools,which} -ic which clang-format
/nix/store/61c4ll3a7sakb8l8nc7899wgy1cwv18i-clang-tools-11.0.0/bin/clang-format
```
