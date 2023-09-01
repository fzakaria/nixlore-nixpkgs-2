From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 14:54:43 +0000
Message-ID: <237439.rc1313144820@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1313085345@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1313085345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1313144820
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -0,0 +1,107 @@
> [...]
> +  libbar = pkgs.libbar;
> +}
> +```
> +
> +But if the package needs e.g. `pkgs.libbar_2` instead, you can change the default `libbar` attribute argument by adding a definition as follows to [`pkgs/top-level/all-packages.nix`](../top-level/all-packages.nix):
> +```nix
> +libfoo = callPackage ../by-name/so/somePackage/package.nix {
> +  libbar = libbar_2;

There's effectively no difference whether something is defined using `pkgs/by-name` or anywhere else. And also in `all-packages.nix`, there's a `with pkgs;` at the top, so `libbar_2 == pkgs.libbar_2` :)
