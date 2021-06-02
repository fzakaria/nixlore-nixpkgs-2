From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 02 Jun 2021 01:49:57 +0000
Message-ID: <124055.rc643595091@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc642207140@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc642207140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r643595091
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  mixFodDeps = beamPackages.fetchMixDeps {
> +    pname = "${pname}-deps";
> +    inherit src version;
> +    sha256 = "18h3hs69nw06msvs3nnymf6p94qd3x1f4d2zawqriy9fr5fz7zx6";
> +    patches = [ ./ecto_sql-fix.patch ];
> +  };
> +
> +  yarnDeps = mkYarnModules {

Maybe just add a comment saying that here yarn2nix was chosen over node2nix from the maintainers experience regarding stability.
The idea would be to make it clear to somebody in the future in case that decision needs to be revisited.
