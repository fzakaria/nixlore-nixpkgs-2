From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-daemon: init at 1.8.28
Date: Mon, 15 May 2023 20:24:34 +0000
Message-ID: <232079.rc1194328040@nixpkgs.nixlore.dev>
In-Reply-To: <232079.rc1194310605@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev> <232079.rc1194310605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079#discussion_r1194328040
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tideways/php-probe.nix b/pkgs/development/tools/misc/tideways/php-probe.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook preInstall
> +
> +    install -D ${soFile} $out/lib/php/extensions/tideways.so
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {

`passthru` makes it convenient to build when updating in an update script, see e.g. https://github.com/NixOS/nixpkgs/blob/9f9fcc1483fb041f4d8708a78d025614d7a03430/pkgs/development/web/bun/default.nix and 
https://github.com/NixOS/nixpkgs/blob/9f9fcc1483fb041f4d8708a78d025614d7a03430/pkgs/applications/version-management/sublime-merge/common.nix#L124-L129
