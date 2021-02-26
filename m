From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.7.20
Date: Fri, 26 Feb 2021 19:43:38 +0000
Message-ID: <114402.rc583876534@nixpkgs.nixlore.dev>
In-Reply-To: <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev> <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402#discussion_r583876534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urfave-cli-completion/v1.nix b/pkgs/development/libraries/urfave-cli-completion/v1.nix
> @@ -0,0 +1,28 @@
> [...]
> +  repo = "cli";
> +  rev = "v${version}";
> +  sha256 = "sha256-ZR3f7aFl0F9pZp/Bz2jpxhVrpkn2VnF6alg2Zc7B46o=";
> +
> +  postFetch = ''
> +    tar xf $downloadedFile --strip=1
> +    # remove shebang
> +    sed -i '1,2d' autocomplete/bash_autocomplete

Can we use substituteInPlace here?
