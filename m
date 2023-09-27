From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 18:55:56 +0000
Message-ID: <257692.rc1339069878@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339069878
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,152 @@
> [...]
> +              eval "val=\''${''$var}";
> +              user=''${val%%:*}
> +              pass=''${val#*:}
> +              # Only replace passwords that are paths (that begin with `/`).
> +              if ! [[ "''$pass" = "''${pass##*/}" ]]; then
> +                eval ''$var=''$(printf '%q' "''$user"):''$(printf '%q' ''$(cat "''$pass"))
> +              fi
> +            done

There's a lot of "dynamic" programming in here. E.g. in Nix you know what variables need to be populated from files and which don't. Instead of rendering env vars and then writing complex bash to parse it, why not just render the bash directly to do the correct thing? That would get rid of the gotcha about passwords starting with `/`.
