From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 12 May 2022 12:56:14 +0000
Message-ID: <158793.rc871346279@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc871342064@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc871342064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r871346279
X-GitHub-Login: cidkidnix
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

Setting PREFIX like that makes the build fail, although I don't need to set `PREFIX=` anymore just DESTDIR
