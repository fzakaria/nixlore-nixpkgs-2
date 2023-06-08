From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-*: change binary name and desktop entry
Date: Thu, 08 Jun 2023 19:56:03 +0000
Message-ID: <235912.rc1223488488@nixpkgs.nixlore.dev>
In-Reply-To: <235912.patch.23b33e39cc33@nixpkgs.nixlore.dev>
References: <235912@nixpkgs.nixlore.dev> <235912.patch.23b33e39cc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235912#discussion_r1223488488
X-GitHub-Login: mweinelt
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

We usually have two ESR releases for 3 months or so every once in a while, when they switch between one and the next. But I don't expect users two install both, but what do I know. Does it make sense to encode the version series (102)?
