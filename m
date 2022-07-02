From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support
Date: Sat, 02 Jul 2022 06:37:05 +0000
Message-ID: <179823.rc912328100@nixpkgs.nixlore.dev>
In-Reply-To: <179823.patch.9b3eb998b9d8@nixpkgs.nixlore.dev>
References: <179823@nixpkgs.nixlore.dev> <179823.patch.9b3eb998b9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179823#discussion_r912328100
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -671,7 +673,14 @@ stdenv.mkDerivation {
> [...]
>    '';
> -  postFixup = lib.optionalString withEfi ''
> +
> +  # Wrap in the correct path for LUKS2 tokens. Must be after the fixup phase
> +  # or the rpath cleanup removes the directories again.
> +  postFixup = lib.optionalString withCryptsetup ''
> +    for f in lib/systemd/systemd-cryptsetup bin/systemd-cryptenroll; do
> +      wrapProgram $out/$f --prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib/cryptsetup

```suggestion
      # This needs to be in LD_LIBRARY_PATH because rpath on a binary is not propagated to libraries using dlopen, in this case `libcryptsetup.so`
      wrapProgram $out/$f --prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib/cryptsetup
```
