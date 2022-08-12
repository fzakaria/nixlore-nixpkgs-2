From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: 0.0.31 -> 0.1.1
Date: Fri, 12 Aug 2022 17:20:03 +0000
Message-ID: <181142.rc944664667@nixpkgs.nixlore.dev>
In-Reply-To: <181142.patch.cf3f70c03dea@nixpkgs.nixlore.dev>
References: <181142@nixpkgs.nixlore.dev> <181142.patch.cf3f70c03dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181142#discussion_r944664667
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9928,7 +9928,17 @@ in {
> [...]
> +      version = "0.9.3";
> +      src = fetchPypi {
> +          inherit (x) pname;
> +          inherit version;
> +          sha256 = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
> +        };
> +      });
> +  });

I'd move this override into the package derivation, otherwise it will probably be ignored when updating the package again.
