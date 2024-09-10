From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Tue, 10 Sep 2024 15:53:59 +0000
Message-ID: <242728.rc1752241147@nixpkgs.nixlore.dev>
In-Reply-To: <242728.rc1654966530@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.rc1654966530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1752241147
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -163,13 +166,15 @@ stdenv.mkDerivation (finalAttrs: {
>        "pulseaudio" = pulseSupport;
>        "rfkill" = rfkillSupport;
>        "sndio" = sndioSupport;
> -      "systemd" = false;
> +      "systemd" = true;

That's what `buildInputs` (i.e. `depsHostTarget`) implies, that it's a runtime linkage.
If it's not used at runtime why would it be there?
