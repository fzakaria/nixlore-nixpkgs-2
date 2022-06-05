From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Require a stateVersion
Date: Sun, 05 Jun 2022 12:08:00 +0000
Message-ID: <176295.rc889685535@nixpkgs.nixlore.dev>
In-Reply-To: <176295.patch.691842f52749@nixpkgs.nixlore.dev>
References: <176295@nixpkgs.nixlore.dev> <176295.patch.691842f52749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176295#discussion_r889685535
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -82,8 +82,6 @@ in
>  
>      stateVersion = mkOption {
>        type = types.str;
> -      default = cfg.release;

Was going to suggest `throw`ing a custom error in `default`, but that will obfuscate _which_ system is missing this info. The module system's built-in message includes the entire attribute path.
(This is assuming NixOS gets hooked into a deployment tool's module system correctly; can't vouch for each of them, but NixOps has an open PR that will accomplish this.)
