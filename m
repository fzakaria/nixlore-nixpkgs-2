From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 10:44:48 +0000
Message-ID: <113661.c859492068@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859492068
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favor of `switch`. Please just use `if`, it's idiomatic and easy to understand. Perhaps a switch construct could be added to the Nix language, but the standard library is not the right place to fix language defects.

I would be delighted to see a switch construct in nix, but I don't feel confident enough it will ever happen to disregard the addition of `switch(-if)` to `lib` as a result. It will soon be 2 years without a major release of nix and general language changes don't seem to be a major focus currently. And even if it was added: Would it be a builtin? In that case we could already proactively “polyfill” it with our own implementation in pure nix. If it were a syntax addition, we'd need to be careful with using it in nixpkgs as it would break evaluation for Nix <= 2.13.

I do think there is a real need for a switch construct: If you have a lot of `else if` cases, it requires some creative formatting choices to keep it half readable, always resulting into a lot of horizontal space used and aligning via whitespace (which causes inflated diffs):

<https://github.com/NixOS/nixpkgs/blob/33968c426b1c91e8a330540c8b430c04df9cd818/pkgs/build-support/bintools-wrapper/default.nix#L70-L87>

If we'd require `nixpkgs-fmt` in the future, such `if` chains would be converted in an unreadable mess as well since it strips any aligning done:
```nix
{
  dynamicLinker =
    /**/
    if sharedLibraryLoader == null then null
    else if targetPlatform.libc == "musl" then "${sharedLibraryLoader}/lib/ld-musl-*"
    else if (targetPlatform.libc == "bionic" && targetPlatform.is32bit) then "/system/bin/linker"
    else if (targetPlatform.libc == "bionic" && targetPlatform.is64bit) then "/system/bin/linker64"
    else if targetPlatform.libc == "nblibc" then "${sharedLibraryLoader}/libexec/ld.elf_so"
    else if targetPlatform.system == "i686-linux" then "${sharedLibraryLoader}/lib/ld-linux.so.2"
    else if targetPlatform.system == "x86_64-linux" then "${sharedLibraryLoader}/lib/ld-linux-x86-64.so.2"
    else if targetPlatform.system == "powerpc64le-linux" then "${sharedLibraryLoader}/lib/ld64.so.2"
    # ARM with a wildcard, which can be "" or "-armhf". 
    else if (with targetPlatform; isAarch32 && isLinux) then "${sharedLibraryLoader}/lib/ld-linux*.so.3"
    else if targetPlatform.system == "aarch64-linux" then "${sharedLibraryLoader}/lib/ld-linux-aarch64.so.1"
    else if targetPlatform.system == "powerpc-linux" then "${sharedLibraryLoader}/lib/ld.so.1"
    else if targetPlatform.isMips then "${sharedLibraryLoader}/lib/ld.so.1"
    else if targetPlatform.isDarwin then "/usr/lib/dyld"
    else if targetPlatform.isFreeBSD then "/libexec/ld-elf.so.1"
    else if lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1"
    else null;
}
```
> `preds` seem redundant to me since they just give a name to already existing operators. It's more idiomatic to use the operators (e.g. `p x && q y`, not `(union p q) x`).

`preds` has its merit especially in regards to `switch-if`. The built in logic operators are not composable, so writing conditions as predicates for `cond`, would always require binding a variable via lambda expression. This can be avoided using `preds`:

<https://github.com/NixOS/nixpkgs/blob/33968c426b1c91e8a330540c8b430c04df9cd818/pkgs/build-support/coq/meta-fetch/default.nix#L40>

This would be `v: isVersion v || isShortVersion v` otherwise. However, I can also sympathize that there is some danger of creating unnecessarily hard to understand code just for the sake of less verbose, prettier code.
