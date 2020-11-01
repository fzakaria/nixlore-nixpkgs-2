From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Sun, 01 Nov 2020 14:56:45 +0000
Message-ID: <101849.rc515631968@nixpkgs.nixlore.dev>
In-Reply-To: <101849.rc512681270@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev> <101849.rc512681270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#discussion_r515631968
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

On a more close inspection I found the bitter truth: it did merge the list of engines but overriding unrelated elements. It looks like it's sorting in alphabetical order by `name` and then merging the respective elements.
