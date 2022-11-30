From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: init at 6.0.2
Date: Wed, 30 Nov 2022 13:18:26 +0000
Message-ID: <203743.rc1035958488@nixpkgs.nixlore.dev>
In-Reply-To: <203743.patch.e4f139a78e9a@nixpkgs.nixlore.dev>
References: <203743@nixpkgs.nixlore.dev> <203743.patch.e4f139a78e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203743#discussion_r1035958488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/helper.nix b/pkgs/applications/misc/yubioath-flutter/helper.nix
> @@ -0,0 +1,46 @@
> [...]
> +      -e 's,mss = .*,mss = "*",g' \
> +      pyproject.toml
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp authenticator-helper.py $out/bin/authenticator-helper
> +    chmod +x $out/bin/authenticator-helper

Why not use install?
