From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 27 Feb 2021 14:35:44 +0000
Message-ID: <101071.rc584132309@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583123732@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583123732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584132309
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,207 @@
> [...]
> +          # 2 - force the new permissions to be user
> +          # 3 - force all perms on the rule to be user
> +          default_owner_prompt = 1
> +
> +          custom_includes = /etc/apparmor.d ${lib.concatMapStringsSep " " (p: "${p}/etc/apparmor.d") cfg.packages}
> +
> +        [qualifiers]
> +          ${pkgs.runtimeShell} = icnu

Indeed, thanks.
