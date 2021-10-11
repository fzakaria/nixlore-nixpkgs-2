From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 11 Oct 2021 12:57:52 +0000
Message-ID: <119110.rc726094216@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r726094216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +      buildInputs = [ nodePackages.node-gyp-build ];
> +    };
> +
> +    youtube-dl = {
> +      postInstall = ''
> +        mkdir bin
> +        ln -s ${youtube-dl}/bin/youtube-dl bin/youtube-dl
> +        cat > bin/details <<EOF

Configuration files do not belong into /bin.
