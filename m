From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 22:42:29 +0000
Message-ID: <94804.rc466724098@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466594719@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466594719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466724098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -647,6 +648,7 @@ in
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
> +      hercules-ci-agent = 318;

setuid workers seem to be a valid usecase for not using `DynamicUser` - but there's no need for static uid allocation.
Please only create the user using `users.users.hercuies-ci-agent` (without at static uid), and only if it's not the default.
