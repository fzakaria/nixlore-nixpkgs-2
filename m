From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 13:10:46 +0000
Message-ID: <189397.rc961663930@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961309251@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961309251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961663930
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -58,6 +52,13 @@ stdenv.mkDerivation rec {
>      gobject-introspection
>      wrapGAppsNoGuiHook
>      python3.pkgs.wrapPython
> +    (python3.pythonForBuild.withPackages (ps: with ps; [
> +      pygobject3

they're checked for during the configuring, added a comment
