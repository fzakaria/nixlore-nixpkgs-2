From: "phisch" <phisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phinger-cursors: init at 1.1
Date: Tue, 01 Feb 2022 05:08:02 +0000
Message-ID: <156943.rc796266602@nixpkgs.nixlore.dev>
In-Reply-To: <156943.rc796227858@nixpkgs.nixlore.dev>
References: <156943@nixpkgs.nixlore.dev> <156943.rc796227858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156943#discussion_r796266602
X-GitHub-Login: phisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/phinger-cursors/default.nix b/pkgs/data/icons/phinger-cursors/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    cp -r phinger-cursors $out/share/icons
> +    cp -r phinger-cursors-light $out/share/icons
> +  '';

Would be better to recursively copy all directories (variants) if possible instead of doing that manually. So future changes require less package maintenance, and phinger-cursors comes with a cursor theme build pipeline that allows to create new variants by just adding a new sprite in a figma document.
