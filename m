From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patray: fix segfault
Date: Tue, 23 May 2023 12:17:27 +0000
Message-ID: <233599.rc1202210324@nixpkgs.nixlore.dev>
In-Reply-To: <233599.patch.8fbf4aa9bec5@nixpkgs.nixlore.dev>
References: <233599@nixpkgs.nixlore.dev> <233599.patch.8fbf4aa9bec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233599#discussion_r1202210324
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/patray/default.nix b/pkgs/tools/audio/patray/default.nix
> @@ -29,11 +29,9 @@ python3.pkgs.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ qt5.wrapQtAppsHook ];
>    postFixup = ''
> -    wrapQtApp $out/bin/patray
> +    wrapQtApp $out/bin/patray --prefix QT_PLUGIN_PATH : ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}

Instead of manually doing `wrapQtAppsHook`'s job here, you just need to add at least
```nix
buildInputs = [
  qt5.qtbase
];
```
so `wrapQtApp` can actually pick up the dependency and set the variable.
