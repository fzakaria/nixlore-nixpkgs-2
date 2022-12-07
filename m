From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Documentation: add vmTools
Date: Wed, 07 Dec 2022 22:04:56 +0000
Message-ID: <197247.rc1042727950@nixpkgs.nixlore.dev>
In-Reply-To: <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
References: <197247@nixpkgs.nixlore.dev> <197247.patch.a6c19474bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197247#discussion_r1042727950
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/vm-tools.section.md b/doc/builders/special/vm-tools.section.md
> @@ -0,0 +1,116 @@
> [...]
> +runInLinuxVM hello
> +
> +# Build inside a VM with extra memory
> +runInLinuxVM (hello.overrideAttrs (_: { memSize = 1024; }))
> +
> +# Use VM with a disk image (implicitly sets `diskImage`, see `vmTools.createEmptyImage`)
> +runInLinuxVM (hello.overrideAttrs (_: { preVM = createEmptyImage { size = 1024; fullName = "vm-image"; }; }))
> +```

Do not use prose in comments, it's hard to read and to discern from *explanatory* comments as we're used to in actual code. 

Not sure about the scope aspect. While the samples are nice and easy on the eye, they're not self-contained and therefore not usable without contextual knowledge that we cannot assume from beginners (even if you say this is for advanced use cases - no one knows: that may be the first thing someone does with Nix, for whatever reason). 

If we had Sphinx, we could have full working samples and highlight the relevant part. I leave it up to you to decorate every one with `{ pkgs }: with pkgs;` or not.

````suggestion
Build the derivation hello inside a VM:

```nix
runInLinuxVM hello
```

Build inside a VM with extra memory:

```nix
runInLinuxVM (hello.overrideAttrs (_: { memSize = 1024; }))
```

Use VM with a disk image (implicitly sets `diskImage`, see 
[`vmTools.createEmptyImage`](#vm-tools-createEmptyImage)):

```nix
runInLinuxVM (hello.overrideAttrs (_: {
  preVM = createEmptyImage {
    size = 1024;
    fullName = "vm-image";
  };
}))
```
````
