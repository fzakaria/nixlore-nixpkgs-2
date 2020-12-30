From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: init at 1.0
Date: Wed, 30 Dec 2020 09:53:24 +0000
Message-ID: <107917.rc550096004@nixpkgs.nixlore.dev>
In-Reply-To: <107917.rc549897641@nixpkgs.nixlore.dev>
References: <107917@nixpkgs.nixlore.dev> <107917.rc549897641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107917#discussion_r550096004
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "0aw17riwgrhsmcndzh7sw2zw8xvn3d203c2gcrqi9nk5pa7fwp9m";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's/printf(element_delimiter)/printf("%s", element_delimiter)/' src/output.c
> +  '';
> +
> +  buildInputs = [ pkg-config glib ];

Looks like it. For that matter, the [wiki](https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats) mentions it.
