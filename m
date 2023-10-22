From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Sun, 22 Oct 2023 20:00:56 +0000
Message-ID: <260193.rc1367961801@nixpkgs.nixlore.dev>
In-Reply-To: <260193.rc1367957322@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.rc1367957322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1367961801
X-GitHub-Login: emilytrau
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

This is a code style choice where we don't create abstractions over the run command semantics so that it can be easily understood when reading the code
