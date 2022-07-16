From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: wrap TOOL and ${targetPrefix}-TOOL if both exist
Date: Sat, 16 Jul 2022 17:47:23 +0000
Message-ID: <181724.c1186250681@nixpkgs.nixlore.dev>
In-Reply-To: <181724@nixpkgs.nixlore.dev>
References: <181724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181724#issuecomment-1186250681
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it uncovers already existing discrepancy:

```
$ nix develop -i -f. pkgsLLVM.xorg.xorgproto
bash-5.1$ dev>printf "int main(){}" | gcc -x c - -o a

bash-5.1$ dev>printf "int main(){}" | x86_64-unknown-linux-gnu-clang -x c - -o a

bash-5.1$ dev>printf "int main(){}" | clang -x c - -o a
x86_64-unknown-linux-gnu-ld: error: cannot open crt1.o: No such file or directory
x86_64-unknown-linux-gnu-ld: error: cannot open crti.o: No such file or directory
x86_64-unknown-linux-gnu-ld: error: cannot open crtbegin.o: No such file or directory
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
x86_64-unknown-linux-gnu-ld: error: cannot open crtend.o: No such file or directory
x86_64-unknown-linux-gnu-ld: error: cannot open crtn.o: No such file or directory
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
