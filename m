From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 06:52:42 +0000
Message-ID: <181723.rc933935865@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913962@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933935865
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DPREFER_SYSTEM_ZSTD=ON"
> +    "-DPREFER_SYSTEM_XXHASH=ON"
> +    "-DPREFER_SYSTEM_GTEST=ON"
> +
> +    "-DWITH_LEGACY_FUSE=ON"

I based that on @tpwrules's derivation (found [here](https://github.com/tpwrules/nixpkgs/blob/1fbed16754ff6a1633cfab69e80ffcdcff7274cd/pkgs/tools/filesystems/dwarfs/default.nix#L84)) which talks about how (most) other FUSE filesystems include a FUSE legacy driver by default too. I haven't went out to confirm it myself, but I trust them.
