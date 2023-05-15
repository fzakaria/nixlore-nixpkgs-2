From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-daemon: init at 1.8.28
Date: Mon, 15 May 2023 20:06:15 +0000
Message-ID: <232079.rc1194310605@nixpkgs.nixlore.dev>
In-Reply-To: <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev> <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079#discussion_r1194310605
X-GitHub-Login: drupol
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

Why defining the sources in `passthru` instead of defining them in a `let/in` clause outside of the scope of the derivation ?
