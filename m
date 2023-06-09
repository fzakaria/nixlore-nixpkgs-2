From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-*: change binary name and desktop entry
Date: Fri, 09 Jun 2023 01:15:33 +0000
Message-ID: <235912.rc1223717169@nixpkgs.nixlore.dev>
In-Reply-To: <235912.rc1223488488@nixpkgs.nixlore.dev>
References: <235912@nixpkgs.nixlore.dev> <235912.rc1223488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235912#discussion_r1223717169
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30812,11 +30812,23 @@ with pkgs;
> [...]
> +  };
>  
>    firefox-esr = firefox-esr-102;
> -  firefox-esr-102 = wrapFirefox firefox-esr-102-unwrapped { };
> +  firefox-esr-102 = wrapFirefox firefox-esr-102-unwrapped {
> +    nameSuffix = "-esr";
> +    desktopName = "Firefox ESR";
> +    wmClass = "firefox-esr";

I think the best way to handle this is to make firefox-esr a symlink to firefox-esr-102 but it is not obvious to me about how to do this in nix.

Maybe we can leave it for later because it will not be a breaking change.
