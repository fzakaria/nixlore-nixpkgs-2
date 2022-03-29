From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Tue, 29 Mar 2022 08:43:11 +0000
Message-ID: <165321.rc837214503@nixpkgs.nixlore.dev>
In-Reply-To: <165321.patch.47417621a5a5@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev> <165321.patch.47417621a5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#discussion_r837214503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -32,25 +42,27 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> -    install -D op $out/bin/op
> +    install -D ${mainProgram} $out/bin/${mainProgram}
> +    runHook postInstall

Please also call preInstall
