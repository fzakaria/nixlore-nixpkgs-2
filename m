From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20230203 -> 20230206
Date: Tue, 07 Feb 2023 00:57:32 +0000
Message-ID: <215006.rc1098068421@nixpkgs.nixlore.dev>
In-Reply-To: <215006.rc1098017823@nixpkgs.nixlore.dev>
References: <215006@nixpkgs.nixlore.dev> <215006.rc1098017823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215006#discussion_r1098068421
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,14 +1,24 @@
> [...]
> +  # required for package to build on `x86_64-darwin`.
> +  clang = clang_14.override {
> +    bintools = stdenv.cc.bintools.override { libc = Libsystem; };
> +    libc = Libsystem;
> +  };
> +in
> +
> +(if stdenv.isDarwin then overrideCC stdenv clang else stdenv).mkDerivation rec {

Unfortunately, when using `clang14Stdenv`, the build fails with the following error on `x86_64-darwin`:
```
signalbackup/setfiletimestamp.cc:41:11: error: use of undeclared identifier 'utimensat'
  return (utimensat(AT_FDCWD, file.c_str(), ntimes, 0) == 0);
```

That's because the `stdenv` for `x86_64-darwin` uses `darwin.apple_sdk_10_2`, which does not include `utimensat`. This isn't an issue for `aarch64-darwin` since it uses `darwin.apple_sdk_11_0` by default. (That's why we use `darwin.apple_sdk_11_0.callPackage` instead of just `callPackage` for this package.)

There may be a more elegant way of using Clang 14 with `darwin.apple_sdk_11_0` on `x86_64-darwin` than what I've done here, but this is the best solution I was able to quickly come up with. Happy to make changes if you or someone else has a better solution.
