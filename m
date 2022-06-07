From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dt-shell-color-scripts: init at 1.0.0
Date: Tue, 07 Jun 2022 02:40:03 +0000
Message-ID: <176537.rc890715571@nixpkgs.nixlore.dev>
In-Reply-To: <176537.patch.1938439de116@nixpkgs.nixlore.dev>
References: <176537@nixpkgs.nixlore.dev> <176537.patch.1938439de116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176537#discussion_r890715571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ drzoidberg ];
> +    };
> +    buildInputs = [ bash ];
> +    nativeBuildInputs = [ makeWrapper ];
> +    installPhase = ''
> +      # Adjust shebangs in all files to comform to nix stadards
> +      find . -type f -exec sed -i "1s/.*/#!\/usr\/bin\/env bash/" {} +

This is the most unclean `patchShebangs` I have ever seen.
