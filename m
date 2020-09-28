From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Mon, 28 Sep 2020 16:28:53 +0000
Message-ID: <99016.rc496081154@nixpkgs.nixlore.dev>
In-Reply-To: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r496081154
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,assets}
> +    # install backend
> +    cp ${backend}/bin/photoprism $out/bin/photoprism

When launching the frontend you currently need to specify the path to the assets. This should probably be done automatically with a wrapper.
