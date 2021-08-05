From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Elemen desktop location fix
Date: Thu, 05 Aug 2021 13:10:44 +0000
Message-ID: <132765.rc683437590@nixpkgs.nixlore.dev>
In-Reply-To: <132765.patch.9e97704b7873@nixpkgs.nixlore.dev>
References: <132765@nixpkgs.nixlore.dev> <132765.patch.9e97704b7873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132765#discussion_r683437590
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -55,6 +61,7 @@ in mkYarnPackage rec {
>      rm "$out/share/element/electron/node_modules"
>      cp -r './node_modules' "$out/share/element/electron"
>      cp $out/share/element/electron/lib/i18n/strings/en_EN.json $out/share/element/electron/lib/i18n/strings/en-us.json
> +    ln -s $out/share/element/electron/lib/i18n/strings/en{,-us}.json

```suggestion
    ln -s $out/share/element/electron/lib/i18n/strings/en{-us,}.json
```
