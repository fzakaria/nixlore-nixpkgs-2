From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 08:03:45 +0000
Message-ID: <181723.rc924187348@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc924000562@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc924000562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r924187348
X-GitHub-Login: keksbg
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

Interestingly `libdwarf` is marked as a dependency of `folly` (Facebook's dependency resolution script doesn't seem to want to output the dependencies and I can't figure out where to look for them in the source, so I'm looking at [the AUR](https://aur.archlinux.org/packages/folly)). We're also missing some other dependencies, although it seems to compile just fine. I'm not entirely sure on how this works, or how many dependencies we can cut off before it begins to break.
