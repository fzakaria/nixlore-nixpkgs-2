From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Fix webroot issues
Date: Mon, 15 Mar 2021 10:52:16 +0000
Message-ID: <116369.rc594232684@nixpkgs.nixlore.dev>
In-Reply-To: <116369.rc594230124@nixpkgs.nixlore.dev>
References: <116369@nixpkgs.nixlore.dev> <116369.rc594230124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116369#discussion_r594232684
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -24,7 +24,7 @@ let
>        Type = "oneshot";
>        User = "acme";
>        Group = mkDefault "acme";
> -      UMask = 0023;
> +      UMask = 0022;

I would assume that acme creates sensitive files with the appropriate permissions regardless of umask. Can we confirm this in the test?
