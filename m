From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Mon, 24 Jan 2022 19:51:51 +0000
Message-ID: <156565.rc791101189@nixpkgs.nixlore.dev>
In-Reply-To: <156565.rc791098884@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.rc791098884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r791101189
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +  '';
> +
> +  postFixup = lib.optionalString enableQt ''
> +    wrapQtApp $out/bin/electrum-grs
> +  '';
> +
> +  postCheck = ''
> +    $out/bin/electrum-grs help >/dev/null

Help page does not display the version on this program.
I used this way because electrum uses it also: https://github.com/NixOS/nixpkgs/commit/3c11b5d91fdb0199fe372a68a85410d04ce127fc
