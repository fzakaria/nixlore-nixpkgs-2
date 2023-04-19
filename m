From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.11.1 -> 0.13.0
Date: Wed, 19 Apr 2023 09:23:15 +0000
Message-ID: <186312.c1514412191@nixpkgs.nixlore.dev>
In-Reply-To: <186312@nixpkgs.nixlore.dev>
References: <186312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186312#issuecomment-1514412191
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compilation can be fixed by using:
> 
> ```
> darwin.apple_sdk_11_0.callPackage pkgs/tools/filesystems/securefs { }
> ```
> 
> in all-packages.nix. But the app still doesn't start then because of:
> 
> ```
> dyld[18747]: Library not loaded: /usr/local/lib/libfuse.2.dylib
>   Referenced from: /nix/store/39lzarsp58z2xyl9kyp8blgq70pklhli-securefs-0.13.0/bin/securefs
>   Reason: tried: '/usr/local/lib/libfuse.2.dylib' (no such file), '/usr/lib/libfuse.2.dylib' (no such file)
> [1]    18747 abort      ./result/bin/securefs --help
> ```
> 
> It needs some rpath / install_name rewriting.

That's expected, see https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/fuse.section.md#fuse-sec-fuse.
