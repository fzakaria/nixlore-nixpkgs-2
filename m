From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 18 Jun 2024 11:20:38 +0000
Message-ID: <214195.rc1644284314@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268804@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644284314
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,188 @@
> [...]
> +      [2]: https://www.segger.com/purchase/licensing/
> +    '';
> +      fetchurl {
> +        inherit url;
> +        inherit (platform) sha256;
> +      };
> +
> +  qt4-bundled = stdenv.mkDerivation {

The package has a hard dependency on QT4. Without QT4, it does not run. Please review the discussion on QT4 at https://github.com/NixOS/nixpkgs/pull/255185 , SEGGER is unwilling to upgrade the QT version.
