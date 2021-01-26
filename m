From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Tue, 26 Jan 2021 16:42:59 +0000
Message-ID: <106759.c767672023@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-767672023
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't test building `glibc` like that. For example:
> 
> ```
> these 6 derivations will be built:
>   /nix/store/3j5j5snlqidzvp8xd51g28rdna4ff5kp-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
>   ...
>   /nix/store/as1n8v21m351rlrpqf169grxr5aa4gsa-glibc-2.32-25-armv7l-unknown-linux-gnueabihf.drv
> ```

What do you mean? When i cross-compiling SD image on `aarch64` I have exactly the same error. On x86-64 there are no issues:
```bash
$ nix-build channel:nixos-unstable -A pkgsCross.armv7l-hf-multiplatform.glibc
this path will be fetched (5.66 MiB download, 26.17 MiB unpacked):
  /nix/store/74axx8fiqavhlpvhvna0akmdwx89jf5f-glibc-2.32-25-armv7l-unknown-linux-gnueabihf
copying path '/nix/store/74axx8fiqavhlpvhvna0akmdwx89jf5f-glibc-2.32-25-armv7l-unknown-linux-gnueabihf' from 'https://cache.nixos.org'...
/nix/store/74axx8fiqavhlpvhvna0akmdwx89jf5f-glibc-2.32-25-armv7l-unknown-linux-gnueabihf
```
