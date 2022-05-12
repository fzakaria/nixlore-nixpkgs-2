From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 12 May 2022 18:02:40 +0000
Message-ID: <158793.rc871669872@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc871342064@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc871342064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r871669872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rvaiya";
> +    repo = "keyd";
> +    rev = "v${version}";
> +    sha256 = "sha256-YZSwXDrzly5OlNh8j+Y2/qYmGHXE5T3ZAvq7e45jVL0=";
> +  };
> +
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];

I only took a quick look at the Makefile. If we can remove PREFIX and it works I think we are good here.
