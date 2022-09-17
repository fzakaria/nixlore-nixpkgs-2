From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-export-templates: strip export template file
Date: Sat, 17 Sep 2022 19:36:00 +0000
Message-ID: <170472.rc973620681@nixpkgs.nixlore.dev>
In-Reply-To: <170472.patch.cb2e69963b67@nixpkgs.nixlore.dev>
References: <170472@nixpkgs.nixlore.dev> <170472.patch.cb2e69963b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170472#discussion_r973620681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/export-templates.nix b/pkgs/development/tools/godot/export-templates.nix
> @@ -10,6 +10,16 @@ godot.overrideAttrs (oldAttrs: rec {
>      mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
>      cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
>    '';
> +  postFixup = ''
> +    ${oldAttrs.postFixup or ""}

```suggestion
  postFixup = oldAttrs.postFixup or "" + ''
```
