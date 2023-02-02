From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 18:35:09 +0000
Message-ID: <214193.rc1094929100@nixpkgs.nixlore.dev>
In-Reply-To: <214193.patch.db9d730b1eca@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.patch.db9d730b1eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1094929100
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace ./CMakeLists.txt \
> +      --replace "determine_version(MULTIPASS_VERSION)" "" \
> +      --replace 'set(MULTIPASS_VERSION ''${MULTIPASS_VERSION})' 'set(MULTIPASS_VERSION "v${version}")'
> +
> +    substituteInPlace ./src/platform/backends/qemu/linux/qemu_platform_detail_linux.cpp \
> +      --replace "OVMF.fd" "${OVMF.fd}/FV/OVMF.fd"

Don't you need to depend on the actual targetPlatform here?
I introduced something like: `OVMF.firmware` so you don't have to think about it, it is only the code though.
