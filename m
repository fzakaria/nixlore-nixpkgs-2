From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.stack ghci linking fails with missing symbol _dl_fatal_printf
Date: Fri, 16 Apr 2021 09:33:38 +0000
Message-ID: <118693.c821050683@nixpkgs.nixlore.dev>
In-Reply-To: <118693@nixpkgs.nixlore.dev>
References: <118693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118693#issuecomment-821050683
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


EDIT:  This below is probably a red herring (false alarm) as `nix-shell -p haskellPackages.ghc  --command ghci` works fine, but has the same "problem".   So now is more likely something with `stack`...

---
Old text:
By searching through the .so files that `ldd` lists and using `nm` to list which symbols are referenced and defined in the .so files, I find that the missing symbol is referenced from

    /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
                 U _dl_fatal_printf@@GLIBC_PRIVATE

A similar symbol, without @GLIBC_PRIVATE is defined in 

```
/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib64/ld-linux-x86-64.so.2
0000000000010af0 T _dl_fatal_printf
```


This is the command I used:

    for f in $(ldd $(which stack) | awk ' /=>/ {print $3}'); do echo $f; nm $f | grep fatal_printf; done
