From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate toplevel {build,host,target}Platform
Date: Mon, 09 Jan 2023 18:22:59 +0000
Message-ID: <209816.rc1064960172@nixpkgs.nixlore.dev>
In-Reply-To: <209816.patch.2eeb34c2737f@nixpkgs.nixlore.dev>
References: <209816@nixpkgs.nixlore.dev> <209816.patch.2eeb34c2737f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209816#discussion_r1064960172
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -452,7 +452,7 @@ self: super: {
>    #
>    # # Depends on itself for testing
>    # doctest-discover = addBuildTool super.doctest-discover
> -  #   (if pkgs.buildPlatform != pkgs.hostPlatform
> +  #   (if pkgs.buildPlatform != pkgs.stdenv.hostPlatform

Since I have apparently been summoned here because of this change in a comment, I have to ask: Why only change one side of this inequality?
