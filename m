From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Sun, 04 Sep 2022 14:19:43 +0000
Message-ID: <189504.rc962321980@nixpkgs.nixlore.dev>
In-Reply-To: <189504.rc962308540@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev> <189504.rc962308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#discussion_r962321980
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -1,84 +1,82 @@
> [...]
> +  ];
> 
>    doCheck = true;
> 
> +  postPatch = ''
> +    stat src/libs/extensionsystem/pluginmanager.cpp
> +    cp ${./src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp} src/libs/extensionsystem/pluginmanager.cpp
> +    cp ${./src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp} src/plugins/welcome/welcomeplugin.cpp

this is for debugging, will remove later

current debug branch is
https://github.com/milahu/nixpkgs/tree/qtcreator-8.0.1-debug
