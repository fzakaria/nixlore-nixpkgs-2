From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foliate: init at 2.6.3
Date: Sat, 10 Apr 2021 14:51:27 +0000
Message-ID: <119001.rc611054078@nixpkgs.nixlore.dev>
In-Reply-To: <119001.patch.ba0e427274a5@nixpkgs.nixlore.dev>
References: <119001@nixpkgs.nixlore.dev> <119001.patch.ba0e427274a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119001#discussion_r611054078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  postFixup = ''
> +    echo "fixing wrapper"
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped

```suggestion
    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped
```
