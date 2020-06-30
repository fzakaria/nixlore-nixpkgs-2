From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Tue, 30 Jun 2020 18:22:39 +0000
Message-ID: <91748.c651963887@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-651963887
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the linker to version 530 from [the cctools port used by Nix](https://github.com/tpoechtrager/cctools-port). This is the latest version Apple currently provides as [open source](https://opensource.apple.com/source/ld64/). However, I cannot get simple C code to link with it. This is the error message:

```
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
```

The same object files link successfully with the linker shipping with Xcode 11.5 (ld version 556.6). It’s possible we have to wait until Apple releases this linker version’s source.
