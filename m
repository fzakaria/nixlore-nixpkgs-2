From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sat, 04 Nov 2023 23:59:41 +0000
Message-ID: <233628.rc1382483450@nixpkgs.nixlore.dev>
In-Reply-To: <233628.rc1382474004@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.rc1382474004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1382483450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -5,89 +5,6 @@
> [...]
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
> -  toTargetOs = platform:
> -    /**/ if platform ? rustc.platform then platform.rustc.platform.os or "none"
> -    else if platform.isDarwin then "macos"
> -    else platform.parsed.kernel.name;
> -
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
> -  toTargetFamily = platform:

> They're at the bottom of the file.

All I see at the bottom of the file is

```nix
  toTargetArch = "arch";
```

but this doesn't work (see error above; this happens for any `Crate.nix` produced by `crate2nix`).

It might be the case that `crate2nix` is applying `toTargetArch` to things you didn't expect it to.  It should stop doing that, but we should maintain the old behavior for one cycle with a `lib.warn` in order to let that migration happen.
