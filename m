From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Tue, 27 Oct 2020 16:16:45 +0000
Message-ID: <101849.rc512832983@nixpkgs.nixlore.dev>
In-Reply-To: <101849.rc512681270@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev> <101849.rc512681270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#discussion_r512832983
X-GitHub-Login: rnhmjoj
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

Yeah, a bit more testing wouldn't hurt.
