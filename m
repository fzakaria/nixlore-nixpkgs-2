From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 31 May 2021 04:47:49 +0000
Message-ID: <124055.rc642207140@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r642207140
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

Just curious here. Why did you choos yarn over node2nix for example?
I thought that the project was using yarn, but it's actually using npm by default.
If it's too much work, feel free to leave it as is. I'm thinking we should perhaps just add a comment as to why this choice was made in case future maintainers want to change this.
