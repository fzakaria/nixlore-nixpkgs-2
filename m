From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Thu, 03 Nov 2022 14:41:36 +0000
Message-ID: <199077.rc1012998108@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012998108
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -216,7 +216,9 @@ in {
>                default = name;
>                description = lib.mdDoc ''
>                  The path to the folder which should be shared.
> -              '';
> +                If it is not an absolute path, it is relative to
> +                [dataDir](#opt-services.syncthing.dataDir).
> +              '';  # because the working directory is set to `dataDir`

Fair point. I thought that override to be unlikely, but yes, that is a possibility.

We can throw an error outright, then, and leave a comment in code instruction to remove the error in 23.05 and to make paths relative by default. How does that sound?
