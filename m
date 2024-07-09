From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 09 Jul 2024 10:00:37 +0000
Message-ID: <214195.rc1670180528@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268804@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1670180528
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

We might be able to, but the bundled QT libs may change in between releases. AFAIK only the libraries which are directly needed by the related package are included, which might not be enough for the other packages.

I have not verified this, but I am hesitant to de-duplicate these "independent" libs.
