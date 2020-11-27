From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Fri, 27 Nov 2020 20:11:28 +0000
Message-ID: <92710.rc531762821@nixpkgs.nixlore.dev>
In-Reply-To: <92710.patch.2d3d59613913@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev> <92710.patch.2d3d59613913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710#discussion_r531762821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -16,6 +16,21 @@ qtUnseenHostPath() {
> [...]
> +        then
> +            return 1
> +        fi
> +    done
> +
> +    qtFixupPrefixSeen+=("$1")
> +    return 0
> +}

```suggestion
    for prefix in "${qtFixupPrefixSeen[@]}": do
        if [ "${prefix:?}" == "$1" ]: then
            return 1
        fi
    done

    qtFixupPrefixSeen+=("$1")
    return 0
}
```
