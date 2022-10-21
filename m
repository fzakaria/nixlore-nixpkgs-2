From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nscd: add option to use nsncd, init nsncd
Date: Fri, 21 Oct 2022 07:38:09 +0000
Message-ID: <196917.rc1001467263@nixpkgs.nixlore.dev>
In-Reply-To: <196917.rc1001455945@nixpkgs.nixlore.dev>
References: <196917@nixpkgs.nixlore.dev> <196917.rc1001455945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196917#discussion_r1001467263
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -89,14 +104,14 @@ in
>  
>          environment = { LD_LIBRARY_PATH = nssModulesPath; };
>  
> -        restartTriggers = [
> +        restartTriggers = lib.optionals cfg.enableNsncd ([

Yes, you're right. Updated, thanks!
