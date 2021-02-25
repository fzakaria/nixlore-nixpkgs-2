From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 19:53:14 +0000
Message-ID: <101071.rc583121804@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583121804
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +    );
> +    environment.etc."apparmor/parser.conf".text = ''
> +      ${if cfg.enableCache then "write-cache" else "skip-cache"}
> +      cache-loc /var/cache/apparmor
> +      Include /etc/apparmor.d
> +    '' +
> +    lib.concatMapStrings (p: "Include ${p}/etc/apparmor.d\n") cfg.packages;
> +    # For aa-logprof

Not sure why that is for that. Mind explaining that in the comment before you forget? :-)
