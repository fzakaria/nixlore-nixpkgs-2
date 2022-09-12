From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 12 Sep 2022 00:16:06 +0000
Message-ID: <172009.rc967911480@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc967846009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc967846009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967911480
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -32,8 +32,7 @@ in
>        enable = mkEnableOption "the MongoDB server";
>  
>        package = mkOption {
> -        default = pkgs.mongodb;

But this option will be overridden with the condition of stateVersion (a little bit below this snippet), so why define a version here? Also, if defined, won't conflict with this same condition?
