From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 18 Jun 2024 11:23:28 +0000
Message-ID: <214195.rc1644287503@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268804@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644287503
X-GitHub-Login: h7x4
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

Please see #255185 and #319342 for context.

We know that the segger software reintroduce qt4 dependencies, but the dependency is not exposed to toplevel, and the package is properly marked as insecure. The user knows what they are doing if they install this package.
