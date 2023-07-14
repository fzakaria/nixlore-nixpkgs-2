From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 17:52:29 +0000
Message-ID: <242681.c1636191842@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1636191842
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gi-crystal needs patched to work correctly with libraries in the nix store. I’m surprised this builds on Linux.

https://github.com/hugopl/gi-crystal/blob/1a76f758be74cb712148f609fc94c611b3d19057/src/generator/lib_gen.cr#L13

If the package name starts with `lib`, that regex will match the package name and version in the store path rather than on the dylib name.

For example, libadwaita is installed in this path on my system:

```
/nix/store/clygv0n6kfbahq5dyfidwzyym5z3nm27-libadwaita-1.3.3/lib/libadwaita-1.0.dylib
```

What it should be finding is `libadwaita-1`. What it gets is `libadwaita-1.3`, which is incorrect.
