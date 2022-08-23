From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 09:40:24 +0000
Message-ID: <187960.rc952390000@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc952367287@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc952367287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r952390000
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,75 @@
> [...]
>    };
> -  appimageContents = appimageTools.extractType2 { inherit name src; };
>  
> -in
> -appimageTools.wrapType2 {
> -  inherit name src;
> +  packageJSON = "${src}/package.json";
> +  yarnLock = "${src}/yarn.lock";

These files are now vendored.
