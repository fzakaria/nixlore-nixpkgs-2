From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:00:23 +0000
Message-ID: <112302.rc571657460@nixpkgs.nixlore.dev>
In-Reply-To: <112302.r585044890@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.r585044890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571657460
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -6,12 +6,14 @@ rec {
> [...]
>                              , passthru ? {}
>                              , ... } @ attrs:
>      stdenv.mkDerivation (attrs // {
>        name = "eclipse-plugin-" + name;
>  
> -      buildInputs = buildInputs ++ [ unzip ];
> +      nativeBuildInputs = nativeBuildInputs ++ [ unzip ];
> +      buildInputs = buildInputs;

Can remove this line
