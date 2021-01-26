From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 26 Jan 2021 13:09:23 +0000
Message-ID: <109585.rc564496920@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.27dadc702de1@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.27dadc702de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r564496920
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-dark-gtk/default.nix b/pkgs/data/themes/gruvbox-dark-gtk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wf4ybnjdp2kbbvz7pmqdnzk94axaqx5ws18f34hrg4y267n0w4g";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/themes/
> +    cp -r ${src} $out/share/themes/${pname}

In the distributed `index.theme` file, the `Name` field is set to `gruvbox-dark`, so it would be better to install to `$out/share/themes/gruvbox-dark`.

Maybe it is better not to install the `.github` subdirectory and the `LICENSE` and `README.md` files.
