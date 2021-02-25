From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:03:39 +0000
Message-ID: <101071.rc583128469@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583128469
X-GitHub-Login: andir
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

Perhaps this would look better as a nix list of attribute sets that are then translated once with once function instead of doing string interpolation over and over again?
