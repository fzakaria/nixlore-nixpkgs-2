From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Tue, 17 Nov 2020 18:32:37 +0000
Message-ID: <102503.rc525393501@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r525393501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -56,6 +56,8 @@ let
>      else if targetPlatform.libc == "nblibc"           then "${libc_lib}/libexec/ld.elf_so"
>      else if targetPlatform.system == "i686-linux"     then "${libc_lib}/lib/ld-linux.so.2"
>      else if targetPlatform.system == "x86_64-linux"   then "${libc_lib}/lib/ld-linux-x86-64.so.2"
> +    # check before generic arm condition
> +    else if targetPlatform.isRemarkable               then "/lib/ld-linux-armhf.so.3"
>      # ARM with a wildcard, which can be "" or "-armhf".
>      else if (with targetPlatform; isAarch32 && isLinux)   then "${libc_lib}/lib/ld-linux*.so.3"

I think the existing condition after already will work fine
```suggestion
    # ARM with a wildcard, which can be "" or "-armhf".
    else if (with targetPlatform; isAarch32 && isLinux)   then "${libc_lib}/lib/ld-linux*.so.3"
```
