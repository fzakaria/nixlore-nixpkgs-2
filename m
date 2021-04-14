From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:36:56 +0000
Message-ID: <119443.rc613446260@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613446260
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-vhxIm20ZUi+RusrAsSY54tv/D570/oMO5qLz9dNqgqo=";
> +  };
> +
> +  vendorSha256 = "sha256-xY9xNuJhkWPgtqA/FBVIp7GuWOv+3nrz6l3vaZVLlIE=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/
> +    ln -s -r "$src/client" "$out/share/"

You probably want to actually copy these to $out rather than symlinking them; that means that users of the output won't end up needlessly pulling down the sources as well.
