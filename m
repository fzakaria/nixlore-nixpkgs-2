From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 18:48:47 +0000
Message-ID: <254788.rc1323432783@nixpkgs.nixlore.dev>
In-Reply-To: <254788.patch.495afc107139@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev> <254788.patch.495afc107139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#discussion_r1323432783
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -1,51 +1,109 @@
> [...]
> +    sourceRoot = "FreeTube.app";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/Applications/FreeTube.app
> +      cp -R . $out/Applications/FreeTube.app
> +      runHook postInstall
> +    '';

It would be better to use Nixpkgs electron instead of the vendor-provided electron. This way of doing it essentially defeats the purpose of Nix.
