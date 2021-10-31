From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:30:00 +0000
Message-ID: <142153.rc739811550@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739811550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -37,6 +57,9 @@ buildPythonPackage rec {
>        --replace /usr/sbin/postmap ${postfix}/bin/postmap
>      substituteInPlace src/mailman/config/schema.cfg \
>        --replace /usr/bin/lynx ${lynx}/bin/lynx
> +
> +    substituteInPlace setup.py \
> +      --replace ",<1.7" ""

Please include the package name that we don't replace wrong version numbers by accident.
