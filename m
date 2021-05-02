From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: set settings.yml permissions using umask
Date: Sun, 02 May 2021 18:29:18 +0000
Message-ID: <121512.rc624735972@nixpkgs.nixlore.dev>
In-Reply-To: <121512.patch.9ea6c1979cb0@nixpkgs.nixlore.dev>
References: <121512@nixpkgs.nixlore.dev> <121512.patch.9ea6c1979cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121512#discussion_r624735972
X-GitHub-Login: andir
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

Any reason we aren't using an intermediary file here as well? e.g. `pkgs.writeText`

Wouldn't the string `EOF` in the JSON document break this code?
