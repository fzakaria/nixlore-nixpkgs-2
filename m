From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.libcxx: backport block.h fix from llvm12
Date: Sun, 28 Feb 2021 09:56:20 +0000
Message-ID: <114608.rc584269598@nixpkgs.nixlore.dev>
In-Reply-To: <114608.patch.bc5a4ae09591@nixpkgs.nixlore.dev>
References: <114608@nixpkgs.nixlore.dev> <114608.patch.bc5a4ae09591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114608#discussion_r584269598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libc++/default.nix b/pkgs/development/compilers/llvm/11/libc++/default.nix
> @@ -15,7 +15,15 @@ stdenv.mkDerivation {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      # Backported from LLVM 12, avoids clashes with commonly used "block.h" header.
> +      url = "https://github.com/llvm/llvm-project/commit/19bc9ea480b60b607a3e303f20c7a3a2ea553369.patch";
> +      sha256 = "sha256-aWa66ogmPkG0xHzSfcpD0qZyZQcNKwLV44js4eiun78=";
> +      stripLen = 1;
> +
> +    })

```suggestion
      stripLen = 1;
    })
```
