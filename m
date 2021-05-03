From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: set settings.yml permissions using umask
Date: Mon, 03 May 2021 07:56:26 +0000
Message-ID: <121512.rc624932067@nixpkgs.nixlore.dev>
In-Reply-To: <121512.rc624735972@nixpkgs.nixlore.dev>
References: <121512@nixpkgs.nixlore.dev> <121512.rc624735972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121512#discussion_r624932067
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -10,17 +10,17 @@ let
> [...]
>      # write NixOS settings as JSON
> -    cat <<'EOF' > settings.yml
> -      ${builtins.toJSON cfg.settings}
> -    EOF
> +    (
> +      umask 077
> +      cat <<'  EOF' > settings.yml
> +        ${builtins.toJSON cfg.settings}

Good idea, thank you!
