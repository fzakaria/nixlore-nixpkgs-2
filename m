From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 10:09:47 +0000
Message-ID: <259964.rc1367876140@nixpkgs.nixlore.dev>
In-Reply-To: <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev> <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#discussion_r1367876140
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21787,10 +21787,10 @@ with pkgs;
> [...]
> -    libgcc = callPackage ../development/libraries/gcc/libgcc {
> -      gcc = gccCrossLibcStdenv.cc;
> -      glibc = glibcCross.override { libgcc = null; };
> -      stdenvNoLibs = gccCrossLibcStdenv;
> +    libgccHostHost = pkgsHostHost.callPackage ../development/libraries/gcc/libgcc {
> +      gcc = pkgsHostHost.gccCrossLibcStdenv.cc;
> +      glibc = pkgsHostHost.glibcCross.override { libgccHostHost = null; };
> +      stdenvNoLibs = pkgsHostHost.gccCrossLibcStdenv;

```suggestion
    libgcc = pkgsHostHost.callPackage ../development/libraries/gcc/libgcc {
      gcc = pkgsHostHost.gccCrossLibcStdenv.cc;
      glibc = pkgsHostHost.glibcCross.override { libgccHostHost = null; };
      stdenvNoLibs = pkgsHostHost.gccCrossLibcStdenv;
```
