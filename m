From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 14:25:27 +0000
Message-ID: <101071.rc584129805@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583121876@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583121876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584129805
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +      cache-loc /var/cache/apparmor
> +      Include /etc/apparmor.d
> +    '' +
> +    lib.concatMapStrings (p: "Include ${p}/etc/apparmor.d\n") cfg.packages;
> +    # For aa-logprof
> +    environment.etc."apparmor/apparmor.conf".text = ''
> +    '';
> +    # For aa-logprof

I don't understand what you'd like here. The comment says `apparmor/apparmor.conf` is for `aa-logprof`, what's more to say? Running `aa-logprof` requires this file.
