From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 11:26:51 +0000
Message-ID: <205954.rc1188517968@nixpkgs.nixlore.dev>
In-Reply-To: <205954.patch.11b967964222@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.patch.11b967964222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1188517968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -38,8 +30,85 @@ stdenv.mkDerivation rec {
> [...]
> +      cp -R usr/* $out/
> +
> +      # use system glibc
> +      rm -f $out/lib/insync/libgcc_s.so.1
> +      rm -f $out/lib/insync/libstdc++.so.6
> +
> +      # remove badly packaged plugins
> +      rm -f $out/lib/insync/PySide2/plugins/platforminputcontexts/libqtvirtualkeyboardplugin.so

```suggestion
      rm $out/lib/insync/PySide2/plugins/platforminputcontexts/libqtvirtualkeyboardplugin.so
```
