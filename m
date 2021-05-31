From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 31 May 2021 16:48:14 +0000
Message-ID: <124055.rc642598915@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc642207140@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc642207140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r642598915
X-GitHub-Login: Ma27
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

From my experience `yarn2nix` is wayy more robust than `node2nix` so `yarn2nix` is usually my first choice :)
