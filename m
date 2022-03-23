From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: 1.2.7-0 -> 1.2.9.0
Date: Wed, 23 Mar 2022 01:26:05 +0000
Message-ID: <164903.rc832758730@nixpkgs.nixlore.dev>
In-Reply-To: <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
References: <164903@nixpkgs.nixlore.dev> <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164903#discussion_r832758730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
> [...]
>      # patch it to look in /etc/opt/brother/scanner/models instead, so nixos environment.etc can make it available
> -    printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=84632 conv=notrunc
> +    if [[ "${stdenv.hostPlatform.system}" == "x86_64-linux" ]]; then
> +      printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=84632 conv=notrunc
> +    fi
> +    if [[ "${stdenv.hostPlatform.system}" == "i686-linux" ]]; then
> +      printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=77396 conv=notrunc
> +    fi

Please do this condition in nix and add the printf line that is required.
