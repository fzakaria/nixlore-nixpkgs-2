From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sun, 14 Feb 2021 04:20:47 +0000
Message-ID: <112959.rc575750836@nixpkgs.nixlore.dev>
In-Reply-To: <112959.rc575720614@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.rc575720614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575750836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  # the Makefile does not work for this, as it assumes the wrong prefix
> +  installPhase = ''
> +    install -D -t $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls
> +  '';
> +
> +  postFixup = ''
> +    sed -i "2 i export PATH=${lib.makeBinPath buildInputs}:\$PATH" $out/bin/zsjed-mkls

I think you might want to use makeWrapper here. You can take a look at somafm-cli for a simple example.
