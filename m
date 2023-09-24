From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_CXXSTDLIB_COMPILE missing in stdenv
Date: Sun, 24 Sep 2023 08:48:58 +0000
Message-ID: <257051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257051
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`stdenv` environments do not contain `NIX_CXXSTDLIB_COMPILE ` variable unlike `NIX_CFLAGS_COMPILE`. Having this variable would be useful for say, having `clangd` see LLVM's `libcxx` which is not present under `include/` but `include/c++/v1`. `cc-wrapper `already adds this under `NIX_CXXSTDLIB_COMPILE@saltSuffix@` in `add-flags.sh` so adding this in `setup-hook.sh` shouldn't be a huge issue but doing this the straightforward way would cause entire nixpkgs to be rebuilt from what I understand. Please correct me if I am wrong or missing something.

@Artturin @Ericson2314 @Mic92
Do you have any insights on this?

Note that my specific case can be solved by just adding the path by myself in a shellHook or something but I am not sure if there can be a more elegant approach.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257051
