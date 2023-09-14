From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Thu, 14 Sep 2023 13:11:42 +0000
Message-ID: <244152.rc1325930595@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353788@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1325930595
X-GitHub-Login: toonn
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

@michaelCTS, do you disagree strongly with the simplification?
