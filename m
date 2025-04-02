From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Wed, 02 Apr 2025 08:04:36 +0000
Message-ID: <245352.rc2024293280@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r2024293280
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -154,24 +154,7 @@ let
>  
>    overrideConfig = let
>      c = cfg.config;
> -    requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
> -    objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable ''
> -      'objectstore' => [
> -        'class' => '\\OC\\Files\\ObjectStore\\S3',

Hmm... Maybe we want to set this with `mkDefault` if the rest of objectstore is set? :thinking:
