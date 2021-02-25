From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 19:51:07 +0000
Message-ID: <101071.rc583120503@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583120503
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +      };
> +      enableCache = lib.mkEnableOption ''caching of AppArmor policies
> +        in <literal>/var/cache/apparmor/</literal>.
> +
> +        Beware that AppArmor policies almost always contain Nix store paths,
> +        and thus produce at each change of these paths
> +        a new cached version accumulating in the cache'';
> +      killUnconfinedConfinables = mkDisableOption ''killing of processes

same
