From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Tue, 23 Jan 2024 09:20:45 +0000
Message-ID: <254332.rc1462963110@nixpkgs.nixlore.dev>
In-Reply-To: <254332.r1838258842@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev> <254332.r1838258842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#discussion_r1462963110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp-bin/package.nix b/pkgs/by-name/sv/svp-bin/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    Exec=${fhs}/bin/SVPManager %f
> +    Icon=svp-manager4.png
> +  '';
> +in
> +stdenv.mkDerivation {
> +  pname = "svp-bin";
> +  inherit (svp-dist) version;
> +  phases = [ "installPhase" ];

phases should not be overwritten in packages. In general most phases don't do much when there is nothing to do.
