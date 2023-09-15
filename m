From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Fri, 15 Sep 2023 14:34:46 +0000
Message-ID: <244152.rc1327378209@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353788@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1327378209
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

Yes, I do. It's not clear to me why we would remove support for a usecase just because of a single if/else, and wait until/if someone does stumble upon the usecase to then have another discussion about a conditional block.

Edit: I currently don't have the bandwidth to make modifications anyway, so it's OK with me if you edit it or even fork it and make another PR. You should have edit access now
