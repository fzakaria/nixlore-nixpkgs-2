From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 19:18:24 +0000
Message-ID: <190312.rc966336317@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101076921@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966336317
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  patches = [];
> +
> +  nativeBuildInputs = [];
> +  buildInputs = [];
> +  doCheck = false;
> +  installFlags = [];
> +  installPhase = ''
> +    sed -i.orig '/install/ s,-[og] root,,g' Makefile

No need to backup the original Makefile. Maybe, the following would be more readable:
```sh
substituteInPlace Makefile --replace 'install -o root -g root' 'install'
```
