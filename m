From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 20:11:47 +0000
Message-ID: <101071.rc584185225@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583128469@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583128469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584185225
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -0,0 +1,301 @@
> [...]
> +  # The config.fonts.fontconfig NixOS module adds many files to /etc/fonts/
> +  # by symlinking them but without exporting them outside of its NixOS module,
> +  # those are therefore added there to this "abstractions/fonts".
> +  "abstractions/fonts" = ''
> +    include "${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/fonts"
> +    ${etcRule {path="fonts"; trail="/**";}}
> +  '';
> +  "abstractions/gnome" = ''

Or maybe I can just factorize the places where there are many `etcRule`s, I'll try and you'll tell me.
