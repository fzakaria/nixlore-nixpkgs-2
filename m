From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 02:40:17 +0000
Message-ID: <124055.rc639361257@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467116@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639361257
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "plausible";
> +    repo = "analytics";
> +    rev = "v${version}";
> +    sha256 = "03lm1f29gwwixnhgjish5bhi3m73qyp71ns2sczdnwnbhrw61zps";
> +  };
> +
> +  mixDeps = beamPackages.fetchMixDeps {

Just a heads up regarding mixDeps. I've merged the PR integrating nix dependencies into mixRelease. If you want to use nix dependencies the attribute you have to pass is mixNixDeps. You can continue to use the fod dependencies, you'll just have to change the name from `mixDeps` to `mixFodDeps`
