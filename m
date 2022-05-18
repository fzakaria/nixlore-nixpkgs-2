From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 12:50:56 +0000
Message-ID: <173439.rc875853307@nixpkgs.nixlore.dev>
In-Reply-To: <173439.rc875792265@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev> <173439.rc875792265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#discussion_r875853307
X-GitHub-Login: mweinelt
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

Not sure if all of them actually work, they're not actively maintained. Exposing them further would be a design decision beyond this update IMO.
