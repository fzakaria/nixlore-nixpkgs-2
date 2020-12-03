From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 03 Dec 2020 13:54:26 +0000
Message-ID: <101071.rc535245077@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc535219033@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc535219033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r535245077
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,201 @@
> [...]
> +        custom_includes = /etc/apparmor.d ${lib.concatMapStringsSep " " (p: "${p}/etc/apparmor.d") cfg.packages}
> +
> +      [qualifiers]
> +        ${pkgs.runtimeShell} = icnu
> +        ${pkgs.bashInteractive}/bin/sh = icnu
> +        ${pkgs.bashInteractive}/bin/bash = icnu
> +    '' + head (match "^.*\\[qualifiers](.*)" # Drop the original [settings] section.
> +                     (readFile "${pkgs.apparmor-utils}/etc/apparmor/logprof.conf"));

Refactored in ju1m/nixpkgs#12. If that's the issue I'm lowlevel pissed nobody cared to notice earlier.
