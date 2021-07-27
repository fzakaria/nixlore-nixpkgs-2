From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5: add qtWrapAllExecutables flag, default for Darwin
Date: Tue, 27 Jul 2021 09:06:03 +0000
Message-ID: <131378.rc677262928@nixpkgs.nixlore.dev>
In-Reply-To: <131378.patch.9462675f70d4@nixpkgs.nixlore.dev>
References: <131378@nixpkgs.nixlore.dev> <131378.patch.9462675f70d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131378#discussion_r677262928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -85,7 +85,7 @@ wrapQtAppsHook() {
>  
>          find "$targetDir" ! -type d -executable -print0 | while IFS= read -r -d '' file
>          do
> -            patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
> +            [ -x "$file" ] && [ ! -z "${qtWrapAllExecutables-}" ] || patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue

```suggestion
            [ -x "$file" ] && [ -n "${qtWrapAllExecutables-}" ] || patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
```
