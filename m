From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: custom policy setup via config.firefox.policies
Date: Sun, 15 Aug 2021 08:48:00 +0000
Message-ID: <134125.rc689055002@nixpkgs.nixlore.dev>
In-Reply-To: <134125.patch.5dc38fe346f0@nixpkgs.nixlore.dev>
References: <134125@nixpkgs.nixlore.dev> <134125.patch.5dc38fe346f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134125#discussion_r689055002
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -72,7 +72,7 @@ let
>  
>    policies = {
>      DisableAppUpdate = true;
> -  };
> +  } // config.firefox.policies or {};
>  
>    policiesJson = writeText "no-update-firefox-policy.json" (builtins.toJSON { inherit policies; });

the name is no longer suitable now, should be changed to something like "firefox-policy.json" I think
