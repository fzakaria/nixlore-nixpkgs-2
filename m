From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 11:42:54 +0000
Message-ID: <173439.rc875792265@nixpkgs.nixlore.dev>
In-Reply-To: <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev> <173439.patch.1d24e9ae37c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#discussion_r875792265
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -1,90 +1,110 @@
> [...]
> +    "systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +    # contrib modules require these
> +    "moduledir=${placeholder "out"}/lib/modules"
> +    "mandir=${placeholder "out"}/share/man"
> +
> +  ];
> +
> +  extraContribModules = [

This name could be misleading, because these are specifically `passwd` modules. There are [other modules](https://git.openldap.org/openldap/openldap/-/tree/master/contrib/slapd-modules), but the implementation in `postBuild` specifically builds `passwd` modules.
