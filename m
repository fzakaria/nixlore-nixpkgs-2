From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: set settings.yml permissions using umask
Date: Sun, 02 May 2021 18:40:37 +0000
Message-ID: <121512.rc624737432@nixpkgs.nixlore.dev>
In-Reply-To: <121512.rc624735972@nixpkgs.nixlore.dev>
References: <121512@nixpkgs.nixlore.dev> <121512.rc624735972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121512#discussion_r624737432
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

Yeah, it would. I don't know any better way, though: writeText creates an additional file in the nix store that I would have to copy over to /var/ and change its permissions to rw.
