From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmbios: Fix build
Date: Mon, 31 Jul 2023 04:13:36 +0000
Message-ID: <246264.rc1278775033@nixpkgs.nixlore.dev>
In-Reply-To: <246264.patch.4a59a84ddbef@nixpkgs.nixlore.dev>
References: <246264@nixpkgs.nixlore.dev> <246264.patch.4a59a84ddbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246264#discussion_r1278775033
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsmbios/default.nix b/pkgs/os-specific/linux/libsmbios/default.nix
> @@ -35,7 +35,9 @@ stdenv.mkDerivation rec {
>      cp -a out/public-include/smbios_c $out/include/
>    '';
>  
> -  preFixup = ''rm -rf "$(pwd)" ''; # Hack to avoid TMPDIR in RPATHs
> +  preFixup = ''

```suggestion
  # Avoid TMPDIR in RPATH
  preFixup = ''
```
