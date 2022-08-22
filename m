From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 15:35:06 +0000
Message-ID: <187887.rc951588806@nixpkgs.nixlore.dev>
In-Reply-To: <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r951588806
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -62,10 +68,21 @@ edk2.mkDerivation projectDscPath {
>  
>    dontPatchELF = true;
>  
> +  passthru.getEfiPrefix = platform:

You could do

```suggestion
  passthru.getEfiPrefix = { platform ? pkgs.stdenv.hostPlatform }:
```

but maybe that's over-engineered, if you only need

```nix
  passthru.efiPrefix = let platform = pkgs.stdenv.hostPlatform; in
```

I'm inclined to assume that if the user wants to set `platform`, they've already set `hostPlatform` for cross compilation.

Then you can also simplify to:

```nix
  passthru = { firmware = ...; variables = ...; };
```

I am completely unfamiliar with this package though, so I don't really know.

You'd be free to add `getEfiPrefix` later if there's a real need.
