From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Sat, 24 Jun 2023 17:42:54 +0000
Message-ID: <238357.rc1240908487@nixpkgs.nixlore.dev>
In-Reply-To: <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1240908487
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -1,34 +1,77 @@
> [...]
> +  compilers that built them don't always produce exactly bit-for-bit
> +  deterministic results.
> +
> +  Since this archive contains no binaries and uses a format (NAR)
> +  specifically designed for bit-exact reproducibility, none of the
> +  requirements above apply to `minimal-bootstrap-sources`.
> +  */
> +  minimal-bootstrap-sources = make-minimal-bootstrap-sources.overrideAttrs(_: {

This will eventually not work because the drv files are cyclic (cyclic hashing problem) even if the input-addressing isn't cyclic. But that's fine. We can use a stub failing FOD with the same hash at that point, just like the fetchers for proprietary things.
