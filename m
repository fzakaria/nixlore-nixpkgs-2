From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Tue, 15 Feb 2022 08:19:58 +0000
Message-ID: <160115.rc806562470@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r806562470
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -10,7 +10,19 @@
>  with lib;
>  
>  let
> -  mkJetBrainsProduct = callPackage ./common.nix { inherit vmopts; };
> +  platforms = lib.platforms.linux ++ [ "x86_64-darwin" "aarch64-darwin" ];

I think this should just be 64-bit linux but I didn't want to change too much.
