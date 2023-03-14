From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Tue, 14 Mar 2023 00:31:56 +0000
Message-ID: <208733.rc1134748300@nixpkgs.nixlore.dev>
In-Reply-To: <208733.patch.6675fcd5ec8f@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.patch.6675fcd5ec8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1134748300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +        --replace 'Exec=AppRun' 'Exec=${name}'
> +      cp -r ${appimageContents}/usr/share/icons $out/share
> +    '';
> +  };
> +
> +  darwin = stdenv.mkDerivation {
> +    inherit pname version src;
> +    meta = meta // { platforms = [ "x86_64-darwin" "aarch64-darwin" ]; };

meta should be last in mkDerivation
