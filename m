From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 14:03:16 +0000
Message-ID: <231435.rc1193891571@nixpkgs.nixlore.dev>
In-Reply-To: <231435.rc1193878018@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.rc1193878018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193891571
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -164,15 +164,19 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  meta = with lib; {
> +  passthru.tests = {
> +    inherit (nixosTests) openvscode-server;
> +  };
> +
> +  meta = {

Fixed!
