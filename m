From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Fix systemd-cryptenroll TPM2 + fix systemd-tmpfiles-setup-dev.service
Date: Mon, 02 May 2022 13:53:47 +0000
Message-ID: <171242.rc862865593@nixpkgs.nixlore.dev>
In-Reply-To: <171242.patch.e01a0827677c@nixpkgs.nixlore.dev>
References: <171242@nixpkgs.nixlore.dev> <171242.patch.e01a0827677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171242#discussion_r862865593
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -674,7 +670,14 @@ stdenv.mkDerivation {
> [...]
>    '';
> -  postFixup = lib.optionalString withEfi ''
> +
> +  postFixup = ''
> +    # Wrap in the correct path for LUKS2 tokens. Must be after the fixup phase
> +    # or the rpath cleanup removes the directories again.
> +    for f in lib/systemd/systemd-cryptsetup bin/systemd-cryptenroll; do
> +      wrapProgram $out/$f --prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib/cryptsetup

Why do we need to set `LD_LIBRARY_PATH`? I was under the assumption that `${systemd}/lib` being in rpath of all systemd binaries calling out libcryptsetup code is sufficient…
