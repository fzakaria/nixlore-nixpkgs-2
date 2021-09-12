From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 13:16:04 +0000
Message-ID: <126289.rc706836653@nixpkgs.nixlore.dev>
In-Reply-To: <126289.rc648923858@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.rc648923858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706836653
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -861,6 +861,7 @@ in
>        unix_chkpwd = {
>          source = "${pkgs.pam}/sbin/unix_chkpwd.orig";
>          owner = "root";
> +        group = "nogroup";

this one is setuid root so we can make it owned by root:root I think.
