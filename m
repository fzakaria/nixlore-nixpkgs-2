From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-folder2channel: init
Date: Fri, 04 Dec 2020 07:39:14 +0000
Message-ID: <101524.rc535894684@nixpkgs.nixlore.dev>
In-Reply-To: <101524.patch.295828b469cb@nixpkgs.nixlore.dev>
References: <101524@nixpkgs.nixlore.dev> <101524.patch.295828b469cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101524#discussion_r535894684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-folder2channel/default.nix b/pkgs/tools/package-management/nix-folder2channel/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, writeScriptBin, buildEnv, git, busybox }:
> +let
> +  nix-folder2channel-script = writeScriptBin "nix-folder2channel" ''
> +    #!${stdenv.shell}
> +    if ! [ -f default.nix ]; then

default.nix can exists at many places including the root diectory of nixpkgs. Not sure how to easily do a better check.
