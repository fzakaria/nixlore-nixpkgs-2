From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Thu, 29 Dec 2022 15:19:05 +0000
Message-ID: <208181.rc1059009549@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.647517783b32@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.647517783b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1059009549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -94,49 +85,99 @@ let
> [...]
>  
> -      siteName = mkOption {
> +      siteUrl = mkOption {
>          type = types.str;
> -        default = "Mattermost";
> -        description = lib.mdDoc "Name of this Mattermost site.";
> +        example = "https://chat.example.com";
> +        description = lib.mdDoc "URL the Mattermost instance is reachable under, without trailing slash.";

This should be asserted
