From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 23 Apr 2021 05:28:18 +0000
Message-ID: <101071.rc618946533@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc616652957@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc616652957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r618946533
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -36,6 +36,7 @@ with lib;
>    security.virtualisation.flushL1DataCache = mkDefault "always";
>  
>    security.apparmor.enable = mkDefault true;
> +  security.apparmor.killUnconfinedConfinables = mkDefault true;

Well, it does not appear to contradict the doc to me, though I've tried to clarify a bit, but tell me if I've missed somthing or if that's not clear enough. See also https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584374591 where I explain why I proposed to still set `killUnconfinedConfinables` in the `hardened.nix` profile.
