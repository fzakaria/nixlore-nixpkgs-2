From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: remove
Date: Fri, 29 Jul 2022 22:51:32 +0000
Message-ID: <183039.rc933666469@nixpkgs.nixlore.dev>
In-Reply-To: <183039.patch.34a04025cf34@nixpkgs.nixlore.dev>
References: <183039@nixpkgs.nixlore.dev> <183039.patch.34a04025cf34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183039#discussion_r933666469
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35743,7 +35743,10 @@ with pkgs;
>  
>    xorex = callPackage ../tools/security/xorex { };
>  
> -  xow = callPackage ../misc/drivers/xow { };
> +  xow = throw (
> +    "Upstream has ended support for xow and the package has been removed" +
> +    "from nixpkgs. Users are urged to switch to xone."
> +  );

This should go in `pkgs/top-level/aliases.nix`.
