From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Tue, 14 Sep 2021 09:52:19 +0000
Message-ID: <126289.rc708106699@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r708106699
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cde.nix b/nixos/modules/services/x11/desktop-managers/cde.nix
> @@ -49,9 +49,10 @@ in {
>      users.groups.mail = {};
>      security.wrappers = {
>        dtmail = {
> -        source = "${pkgs.cdesktopenv}/bin/dtmail";
> -        group = "mail";
>          setgid = true;
> +        owner = "nobody";

This module appears unnmaintained.
