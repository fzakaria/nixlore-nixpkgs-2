From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added adw-gtk3 gtk theme
Date: Thu, 16 Jun 2022 01:26:37 +0000
Message-ID: <177821.rc898613030@nixpkgs.nixlore.dev>
In-Reply-To: <177821.patch.2c0379f774fd@nixpkgs.nixlore.dev>
References: <177821@nixpkgs.nixlore.dev> <177821.patch.2c0379f774fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177821#discussion_r898613030
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adw-gtk3/default.nix b/pkgs/data/themes/adw-gtk3/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +    sha256 = "1wv86w9vvrdzppiy5isbd38h6xbs5h5ibjagwxkx0yj3iyvz5qd0";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/themes/adw-gtk3
> +    cp -r * $out/share/themes/adw-gtk3
> +  '';
> +  passthru.updateAction = "${update-nix-fetchgit}/bin/update-nix-fetchgit *";

If you mean `passthru.updateScript`, you can use `nix-update-script` (for `fetchFromGitHub`).
