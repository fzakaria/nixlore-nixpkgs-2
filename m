From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 26 Jun 2023 08:18:22 +0000
Message-ID: <238357.rc1241805868@nixpkgs.nixlore.dev>
In-Reply-To: <238357.rc1240908487@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.rc1240908487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1241805868
X-GitHub-Login: ghost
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

You're absolutely right.  We should just do it now and get it over with.  @Ericson2314 @emilytrau, please take a look at c8080b06a945 which implements this.  Here's what the failure looks like on the console:

![bootfail2](https://github.com/NixOS/nixpkgs/assets/54836058/27d0f06d-e698-44ca-8ef9-c16233924f8a)
