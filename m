From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 18:02:32 +0000
Message-ID: <119443.rc613463152@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613447336@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613447336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613463152
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorSha256 = "sha256-xY9xNuJhkWPgtqA/FBVIp7GuWOv+3nrz6l3vaZVLlIE=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/
> +    ln -s -r "$src/client" "$out/share/"
> +    ln -s -r "$src/webassets" "$out/share/"
> +  '';
> +

The docs are here: https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes (look for `tests`, it's not actually a meta attribute)

passthru is effectively a set of attributes which don't affect the build of the package itself; passthru.tests means that the "tests" attribute set becomes available on the output package.

passthru.tests is a convention for finding relevant tests for a package.
