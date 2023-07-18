From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:20:27 +0000
Message-ID: <235024.rc1266103300@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266072831@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266072831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266103300
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  # driver.
> +  postFixup = ''
> +    find "$out/bin" "$out/lib" -type f -executable -print0 | while IFS= read -r -d "" f; do
> +      if isELF "$f" && [[ $(patchelf --print-needed "$f" || true) == *libcuda.so* ]]; then
> +        addOpenGLRunpath "$f"
> +      fi
> +    done
> +  '';

I realize it doesn't *currently* matter because of the way this hook is written, but that would require that I use a hook from a *particular* version cudaPackage, when the DCGM build system explicitly uses 3 of them. I did not want to be biased.
