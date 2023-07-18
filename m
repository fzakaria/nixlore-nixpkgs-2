From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:30:29 +0000
Message-ID: <235024.rc1266109011@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266072831@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266072831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266109011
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

Fair enough. I can switch to the hook and just add a comment that it doesn't *actually* pick a version for you. Yes, I was very surprised to find that DCGM needs all three and I did try to change their build system to avoid that. However, as noted in my comments to @Kiskae's review, it is *not* a trivial change to their build system to achieve that.
