From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ehtim: init at 1.2.4
Date: Thu, 29 Sep 2022 21:39:04 +0000
Message-ID: <193259.rc984043453@nixpkgs.nixlore.dev>
In-Reply-To: <193259.rc982914969@nixpkgs.nixlore.dev>
References: <193259@nixpkgs.nixlore.dev> <193259.rc982914969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193259#discussion_r984043453
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ehtim/default.nix b/pkgs/development/python-modules/ehtim/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "achael";
> +    repo = "eht-imaging";
> +    rev = "v${version}";
> +    sha256 = "ZeacOUve1QHX4Ei61GHEMtbqyfOV7Cj9q7+sH/lQR+w=";
> +  };
> +  patches = [ ./silence.patch ];

I don't think that this is a compelling reason to patch this behavior out by default, I believe we should keep upstream's intentions in this regard. A user can always patch that locally if needed.
