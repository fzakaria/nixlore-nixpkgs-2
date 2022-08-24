From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: init at 3.0.2
Date: Wed, 24 Aug 2022 14:11:56 +0000
Message-ID: <187997.rc953856464@nixpkgs.nixlore.dev>
In-Reply-To: <187997.rc953206601@nixpkgs.nixlore.dev>
References: <187997@nixpkgs.nixlore.dev> <187997.rc953206601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187997#discussion_r953856464
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    sha256 = "sha256-5AMqBXxJZOtI0/2NrEjrUfNXWKc7sn6kZX26766LBUM=";
> +  };
> +
> +  postPatch = ''
> +    # This mapping triggers network access on docs generation: https://github.com/RIPE-NCC/ripe-atlas-tools/issues/235
> +    sed -i '/^intersphinx_mapping/d' docs/conf.py
> +    # Ensure user-agent is picked up during build
> +    echo "include ripe/atlas/tools/user-agent" >> MANIFEST.in

Done here: https://github.com/RIPE-NCC/ripe-atlas-tools/pull/236
