From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: fix script dependencies on bash and dialog
Date: Sat, 05 Nov 2022 18:50:11 +0000
Message-ID: <199581.rc1014681833@nixpkgs.nixlore.dev>
In-Reply-To: <199581.rc1014524013@nixpkgs.nixlore.dev>
References: <199581@nixpkgs.nixlore.dev> <199581.rc1014524013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199581#discussion_r1014681833
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gammu/default.nix b/pkgs/applications/misc/gammu/default.nix
> @@ -17,7 +17,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = [ ./bashcomp-dir.patch ./systemd.patch ];
> +  patches = [ ./bashcomp-dir.patch ./systemd.patch ./gammu-config-dialog.patch ];
> +  postPatch = ''
> +    substituteInPlace utils/jadmaker --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace utils/gammu-config --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace utils/gammu-config --replace "NIX_PUT_DIALOG_PATH_HERE" "${dialog}/bin/dialog"

We can also use `patchShebangs` for the other rules. See: https://discourse.nixos.org/t/what-is-the-patchshebangs-command-in-nix-build-expressions/12656#32-explicitly-6
