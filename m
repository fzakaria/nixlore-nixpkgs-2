From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Fri, 16 Sep 2022 09:20:47 +0000
Message-ID: <188890.rc972824635@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r972824635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
> +      if [ -e tmcbeans_"$size"x"$size"x32.png ]
> +      then
> +        mv tmcbeans_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/tmcbeans.png
> +      else
> +        convert -resize "$size"x"$size" $out/tmcbeans/nb/tmcbeans.png $out/share/icons/hicolor/"$size"x"$size"/apps/tmcbeans.png
> +      fi
> +    done;

```suggestion
    done;
    
    runHook postInstall
```
