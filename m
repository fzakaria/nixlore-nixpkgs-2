From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 13:02:33 +0000
Message-ID: <104553.rc528332634@nixpkgs.nixlore.dev>
In-Reply-To: <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528332634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -116,14 +107,14 @@ stdenv.mkDerivation rec {
> [...]
> -    remove-references-to -t ${libpulseaudio.dev} "$(readlink -f $pulse/lib/libpulse.so)"
> +  postInstall = ''
> +    moveToOutput "share/systemd/user/pipewire-pulse.*" "$pulse"
> +    moveToOutput "lib/systemd/user/pipewire-pulse.*" "$pulse"
> +    moveToOutput "bin/pipewire-pulse" "$pulse"
>    '';
>  
> +  doCheck = true;

nit: this should remain in the same place according to https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md.
