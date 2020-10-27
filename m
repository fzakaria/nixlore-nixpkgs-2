From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Tue, 27 Oct 2020 15:00:37 +0000
Message-ID: <101849.rc512767529@nixpkgs.nixlore.dev>
In-Reply-To: <101849.rc512681270@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev> <101849.rc512681270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#discussion_r512767529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -3,32 +3,110 @@
> [...]
> +
> +    # write NixOS settings
> +    cat <<'EOF' > settings.yml
> +      ${generators.toYAML { } cfg.settings}
> +    EOF
> +
> +    # merge the two files
> +    ${pkgs.yq-go}/bin/yq m -P -i settings.yml "$default"

I still don't have a good feeling about this but the current way is probably more terrible.
