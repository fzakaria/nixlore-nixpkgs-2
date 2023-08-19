From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Sat, 19 Aug 2023 06:30:03 +0000
Message-ID: <249879.rc1299130357@nixpkgs.nixlore.dev>
In-Reply-To: <249879.rc1299074617@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev> <249879.rc1299074617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#discussion_r1299130357
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -25,8 +25,7 @@ npmInstallHook() {
>          else "invalid type " + $typ | halt_error end' "${npmWorkspace-.}/package.json")
>  
>      while IFS= read -r man; do
> -        mkdir -p "$out/share/man"
> -        ln -s "$packageOut/$man" "$out/share/man"
> +        installManPage "$packageOut/$man"

TIL about "installManPage", thanks! No objection to leaving that bug for now, it's still better than the previous or current status and I don't want to block this particular PR on the man page question.
