From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utm: 4.1.6 -> 4.2.5
Date: Fri, 05 May 2023 16:45:37 +0000
Message-ID: <230132.rc1186302800@nixpkgs.nixlore.dev>
In-Reply-To: <230132.rc1186252084@nixpkgs.nixlore.dev>
References: <230132@nixpkgs.nixlore.dev> <230132.rc1186252084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230132#discussion_r1186302800
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
> @@ -33,6 +34,11 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/utmapp/UTM.git";
> +    rev-prefix = "v";
> +  };
> +

Does `nix-update-script` distinguish pre-releases?

Maybe I'm missing something but it [doesn't look like it does](https://github.com/Mic92/nix-update/blob/6639ad481c667be11b50fd482b30b4702922df63/nix_update/version/github.py#L13-L36); the Atom feeds it parses ([UTM's as an example](https://github.com/utmapp/UTM/releases.atom)) don't seem to encode this information.
