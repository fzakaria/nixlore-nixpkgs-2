From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmenu: init at 3.0.1
Date: Sat, 25 Jun 2022 10:46:12 +0000
Message-ID: <178812.rc906667338@nixpkgs.nixlore.dev>
In-Reply-To: <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
References: <178812@nixpkgs.nixlore.dev> <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178812#discussion_r906667338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/pmenu/default.nix b/pkgs/tools/X11/pmenu/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "phillbush";
> +    repo = "pmenu";
> +    rev = "v${version}";
> +    sha256 = "sha256-xeOiJEOPz5QEMlWP6bWhTjmj4tfNqh3rsEVmnKvrKuM=";
> +  };
> +
> +  buildInputs = with xorg; [

X11 dependencies should be declared explicitly in the input set, not as subsets of xorg.
