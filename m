From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Sat, 05 Dec 2020 04:17:47 +0000
Message-ID: <102949.rc536508177@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.e574fa76996e@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.e574fa76996e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r536508177
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -60,43 +51,9 @@ qtOwnPathsHook() {
> [...]
> -                echo "wrapping $file -> $target"
> -                rm "$file"
> -                makeQtWrapper "$target" "$file"
> -            fi
> -        done
> -    done
> +    # Extend the appsWrapperArgs for wrapAppsHook
> +    appsWrapperArgs+=qtWrapperArgs

I'm sure you know Bash better than I do :sweat_smile: but why isn't this,

```.sh
appsWrapperArgs+=( "${qtWrapperArgs[@]}" )
```
