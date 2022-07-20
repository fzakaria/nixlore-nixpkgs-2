From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Wed, 20 Jul 2022 01:37:18 +0000
Message-ID: <181723.rc925085166@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc924000562@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc924000562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r925085166
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    bison
> +    boost.dev
> +    cmake
> +    fmt_8
> +    git
> +    libdwarf.dev

I usually start with nothing and add dependencies until it works. It seems `libdwarf` is only used for an experimental feature `dwarfs` has no need for so I don't see a reason to include it. Nix's default Folly build does not include it either.
