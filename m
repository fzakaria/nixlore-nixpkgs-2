From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Sun, 22 Oct 2023 22:21:12 +0000
Message-ID: <260193.rc1367978807@nixpkgs.nixlore.dev>
In-Reply-To: <260193.rc1367957322@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.rc1367957322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1367978807
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
> @@ -0,0 +1,97 @@
> [...]
> +    '';
> +} ''
> +  # Unpack
> +  tar xf ${src}
> +  cd binutils-${version}
> +
> +  # Patch
> +  ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}

I would rather have simple forest and complex trees, than simple trees and complex forest, if that makes sense.

If you do anything at all, no matter how baroque, to deduplicate these packages, I will probably prefer it. I find it easier to read.
