From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 20:18:29 +0000
Message-ID: <257692.rc1339162556@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339056793@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339056793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339162556
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,152 @@
> [...]
> +              user=''${val%%:*}
> +              pass=''${val#*:}
> +              # Only replace passwords that are paths (that begin with `/`).
> +              if ! [[ "''$pass" = "''${pass##*/}" ]]; then
> +                eval ''$var=''$(printf '%q' "''$user"):''$(printf '%q' ''$(cat "''$pass"))
> +              fi
> +            done
> +            exec ${cfg.package}/bin/anki --syncserver

Done
