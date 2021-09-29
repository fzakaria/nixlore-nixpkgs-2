From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt: use isELF and isMachO in wrapQtAppsHook
Date: Wed, 29 Sep 2021 09:55:24 +0000
Message-ID: <139764.rc718348390@nixpkgs.nixlore.dev>
In-Reply-To: <139764.patch.ee33a90c568c@nixpkgs.nixlore.dev>
References: <139764@nixpkgs.nixlore.dev> <139764.patch.ee33a90c568c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139764#discussion_r718348390
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -85,7 +85,7 @@ wrapQtAppsHook() {
>  
>          find "$targetDir" ! -type d -executable -print0 | while IFS= read -r -d '' file
>          do
> -            patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
> +            ifELF "$file" || isMachO "$file" || continue

`isELF` typo?
