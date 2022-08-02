From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 02 Aug 2022 03:51:26 +0000
Message-ID: <181723.rc935089166@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913962@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r935089166
X-GitHub-Login: tpwrules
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

IMO that seems too complicated for now and I don't think anything currently existing has the option like that. It should either have both 2 and 3, or just 3. We can see if a legacy usecase presents itself down the line.
