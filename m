From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:53:38 +0000
Message-ID: <185427.rc939556206@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.712af312579d@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.712af312579d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939556206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    dpkg -x $src $out/tmp
> +    sed -i 's/Exec=cinny/Exec=cinny-desktop/g' $out/tmp/usr/share/applications/cinny.desktop
> +    cp $out/tmp/usr/bin/cinny $out/bin/cinny-desktop
> +    cp -r $out/tmp/usr/share/* $out/share/
> +    ${if disableCompositing then "wrapProgram $out/bin/cinny-desktop --set WEBKIT_DISABLE_COMPOSITING_MODE 1" else ""}

```suggestion
    ${lib.optionalString disableCompositing "wrapProgram $out/bin/cinny-desktop --set WEBKIT_DISABLE_COMPOSITING_MODE 1"}
```
