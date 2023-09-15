From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Fri, 15 Sep 2023 11:03:06 +0000
Message-ID: <255185.rc1327138393@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1327138393
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    '';
> +      fetchurl {
> +        inherit url;
> +        inherit (platform) sha256;
> +        curlOpts = "--data accept_license_agreement=accepted";
> +      };
> +
> +  qt4-bundled = stdenv.mkDerivation {

Why have this as a second derivation and not just as part of the main one?
