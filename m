From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Mon, 09 Aug 2021 08:38:46 +0000
Message-ID: <130105.rc685009809@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc683202141@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc683202141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r685009809
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  # there is no logo in the tarball so we grab it from github and convert it in the build phase
> +  postUnpack = ''
> +    cp source/aether-core/aether/client/src/app/ext_dep/images/Linux-Windows-App-Icon.png ${sourceRoot}
> +  '';
> +
> +  buildPhase = ''
> +    convert Linux-Windows-App-Icon.png -resize 512x512 aether.png

done. had to add relative ``../source`` though.
