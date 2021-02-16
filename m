From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: darwin fixes
Date: Tue, 16 Feb 2021 06:48:48 +0000
Message-ID: <112440.rc576583426@nixpkgs.nixlore.dev>
In-Reply-To: <112440.patch.251add14cf97@nixpkgs.nixlore.dev>
References: <112440@nixpkgs.nixlore.dev> <112440.patch.251add14cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112440#discussion_r576583426
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -108,6 +109,10 @@ stdenv.mkDerivation rec {
>      # this script isn't marked as executable b/c it's indirectly used by meson. Needed to patch its shebang
>      chmod +x ./scripts/shaderinclude.pl
>      patchShebangs .
> +    # avoid conflicts with libc++ include for <version>
> +    mv VERSION QEMU_VERSION

I think upstream would also appreciate if you propose this fix.
