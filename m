From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 26 Jul 2023 09:10:41 +0000
Message-ID: <244152.rc1274628339@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353788@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1274628339
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    installPhase = ''
> +    appDir="$out/Applications/${appName}.app"
> +    binDir="$appDir"/Contents/MacOS
> +
> +    mkdir -p $out/bin
> +    if [[ "${toString isDmg}" = "1" ]] ; then
> +      # .dmg uses sourceRoot, which means PWD is already in the sourceRoot

It does seem like a valid usecase. Is it a problem that it's handled?
