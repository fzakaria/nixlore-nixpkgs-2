From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 19:06:04 +0000
Message-ID: <94804.rc466625907@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466594719@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466594719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466625907
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -647,6 +648,7 @@ in
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
> +      hercules-ci-agent = 318;

I don't think static allocation is strictly necessary. `DynamicUser` doesn't seem to be an option because it is not compatible with setuid workers. Although those aren't implemented yet, going back and forth will require the migration of state directories, twice.
