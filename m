From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wimboot: fix builds under binutils 2.34+
Date: Sun, 31 Jan 2021 03:04:23 +0000
Message-ID: <111376.rc567356244@nixpkgs.nixlore.dev>
In-Reply-To: <111376.patch.331935870af2@nixpkgs.nixlore.dev>
References: <111376@nixpkgs.nixlore.dev> <111376.patch.331935870af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111376#discussion_r567356244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wimboot/default.nix b/pkgs/tools/misc/wimboot/default.nix
> @@ -14,12 +14,19 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> -    # Fix for newer binutils
> +    # Fixes for newer binutils
> +    # Add R_X86_64_PLT32 as known reloc target
>      (fetchpatch {
>        url =
>          "https://github.com/ipxe/wimboot/commit/91be50c17d4d9f463109d5baafd70f9fdadd86db.patch";

```suggestion
      url = "https://github.com/ipxe/wimboot/commit/91be50c17d4d9f463109d5baafd70f9fdadd86db.patch";
```
