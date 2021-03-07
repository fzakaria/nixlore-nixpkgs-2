From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 06:54:39 +0000
Message-ID: <114881.rc588983238@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r588983238
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -1,34 +1,45 @@
> [...]
> +      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/giac/patches/pari_2_11.patch?id=21ba7540d385a9864b44850d6987893dfa16bfc0";
> +      sha256 = "sha256-vEo/5MNzMdYRPWgLFPsDcMT1W80Qzj4EPBjx/B8j68k=";
> +    })
> +  ] ++ lib.optionals (!enableGUI) [
> +    # when enableGui is false, giac is compiled without fltk. That
> +    # means some outputs differ in the make check. Patch around this:
> +    (fetchpatch {
> +      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/giac/patches/nofltk-check.patch?id=7553a3c8dfa7bcec07241a07e6a4e7dcf5bb4f26";

```suggestion
      name = "nofltk-check.patch";
      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/giac/patches/nofltk-check.patch?id=7553a3c8dfa7bcec07241a07e6a4e7dcf5bb4f26";
```
