From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.3.14493
Date: Fri, 10 Mar 2023 23:04:59 +0000
Message-ID: <220541.rc1132957185@nixpkgs.nixlore.dev>
In-Reply-To: <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
References: <220541@nixpkgs.nixlore.dev> <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220541#discussion_r1132957185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  appimageContents = extractApp {
> +    inherit name src;
> +  };
> +
> +  appimage = appimageTools.wrapAppImage {
> +    inherit name;
> +    src = appimageContents;
> +    extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.targetPkgs pkgs) ++ [ pkgs.libsecret pkgs.libcef pkgs.zlib pkgs.xorg.xcbutilkeysyms pkgs.libdbusmenu-gtk3 pkgs.libdbusmenu pkgs.pcre pkgs.jetbrains.jdk pkgs.xorg.xcbutilkeysyms pkgs.xorg.libXext ];

```suggestion
    extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.targetPkgs pkgs)
      ++ with pkgsM [
      libsecret libcef zlib xorg.xcbutilkeysyms libdbusmenu-gtk3 libdbusmenu pcre jetbrains.jdk xorg.xcbutilkeysyms xorg.libXext
    ];
```
