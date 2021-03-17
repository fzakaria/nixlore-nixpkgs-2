From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: don't reference aliases in packages
Date: Wed, 17 Mar 2021 08:31:05 +0000
Message-ID: <116564.rc595805145@nixpkgs.nixlore.dev>
In-Reply-To: <116564.patch.40d746ed7bfe@nixpkgs.nixlore.dev>
References: <116564@nixpkgs.nixlore.dev> <116564.patch.40d746ed7bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116564#discussion_r595805145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -107,7 +107,7 @@ let
>      mirakurun = super.mirakurun.override rec {
>        nativeBuildInputs = with pkgs; [ makeWrapper ];
>        postInstall = let
> -        runtimeDeps = [ nodejs ] ++ (with pkgs; [ bash which v4l_utils ]);
> +        runtimeDeps = [ nodejs ] ++ (with pkgs; [ bash which v4l-utils ]);

That will get overwritten with the next update.
