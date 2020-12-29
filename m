From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: init at 1.0
Date: Tue, 29 Dec 2020 22:23:36 +0000
Message-ID: <107917.rc549872911@nixpkgs.nixlore.dev>
In-Reply-To: <107917.patch.06e80a5930a2@nixpkgs.nixlore.dev>
References: <107917@nixpkgs.nixlore.dev> <107917.patch.06e80a5930a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107917#discussion_r549872911
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0aw17riwgrhsmcndzh7sw2zw8xvn3d203c2gcrqi9nk5pa7fwp9m";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's/printf(element_delimiter)/printf("%s", element_delimiter)/' src/output.c
> +  '';
> +
> +  buildInputs = [ pkgconfig glib ];

```suggestion
  buildInputs = [ pkg-config glib ];
```
