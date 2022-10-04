From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubuntu-font-family: use mkDerivation
Date: Tue, 04 Oct 2022 15:03:16 +0000
Message-ID: <193943.rc986992555@nixpkgs.nixlore.dev>
In-Reply-To: <193943.rc986918165@nixpkgs.nixlore.dev>
References: <193943@nixpkgs.nixlore.dev> <193943.rc986918165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193943#discussion_r986992555
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ubuntu-font-family/default.nix b/pkgs/data/fonts/ubuntu-font-family/default.nix
> @@ -1,26 +1,30 @@
> [...]
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/ubuntu
> +  installPhase = ''
> +    install -D -m 644 -t "$out/share/fonts/truetype" *.ttf
>    '';
>  
> -  sha256 = "090y665h4kf2bi623532l6wiwkwnpd0xds0jr7560xwfwys1hiqh";
> +  outputHashMode = "recursive";
> +  outputHash = "sha256-EEcYtOeOd2DKyRLo1kG7lk8euaFilCFMXMJNAosxHiQ=";

From what I understand, the output only depends on the current version used, so it would make sense to use a fixed-output derivation. Are you seeing something that would make this derivation variable (other than current version)?
