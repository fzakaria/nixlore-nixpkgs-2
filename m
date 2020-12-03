From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 03 Dec 2020 14:52:29 +0000
Message-ID: <101071.rc535298942@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc535219033@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc535219033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r535298942
X-GitHub-Login: ju1m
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

Well found @bqv! This is indeed the IFD, it was not `closureInfo` as [previously thought](https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-704920361). I had understood @edolstra's sentence as asking where was the PR, but he was in fact asking where was the IFD. 
I was able to make `hydra-eval-jobs` pass `nixos.tests.hardened` and `nixos.tests.transmission` with https://github.com/ju1m/nixpkgs/pull/12 , and make it crash without.
