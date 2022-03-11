From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchbay: init at 8.1.0
Date: Fri, 11 Mar 2022 22:49:08 +0000
Message-ID: <163692.rc825175543@nixpkgs.nixlore.dev>
In-Reply-To: <163692.patch.b420440aa930@nixpkgs.nixlore.dev>
References: <163692@nixpkgs.nixlore.dev> <163692.patch.b420440aa930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163692#discussion_r825175543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb-patchbay/default.nix b/pkgs/applications/networking/ssb-patchbay/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  symlinkJoin {
> +    inherit name;
> +    paths = [ binary ];
> +
> +    postBuild = ''
> +      mkdir -p $out/share/pixmaps/ $out/share/applications
> +      cp ${appimage-contents}/patchbay.png $out/share/pixmaps
> +      cp ${desktopItem}/share/applications/* $out/share/applications/

```suggestion
```
Please use copyDesktopItems instead.
