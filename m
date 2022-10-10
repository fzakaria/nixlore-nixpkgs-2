From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Mon, 10 Oct 2022 03:51:58 +0000
Message-ID: <194942.rc990898375@nixpkgs.nixlore.dev>
In-Reply-To: <194942.rc990845744@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.rc990845744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r990898375
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/bin
> +      cp -r ./* $out/
> +
> +      ln -s $out/balena $out/bin/balena

Unfortunately, balena-cli does not bundle itself into a single excutable, and relies on modules/directories within the directory the executable runs from. So I just linked it. 

Btw, thank you for taking time to review!
