From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 21:46:25 +0000
Message-ID: <94610.rc487581257@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471777075@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471777075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r487581257
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> +          new = "children.\"cn={1}${cfg.database}\".attrs.olcRootPW";
> +          newValue = "{ path = \"${cfg.rootpwFile}\"; }";
> +          note = "The file should contain only the password (without \"rootpw \" as before)"; }
> +      ];
> +    in (optional (cfg.extraConfig != "" || cfg.extraDatabaseConfig != "") ''
> +      The options `extraConfig` and `extraDatabaseConfig` of `services.openldap`
> +      are deprecated. This is due to the deprecation of `slapd.conf`
> +      upstream. Please migrate to `services.openldap.settings`.

Sure, I wanted to support this for one release while displaying the warning, but I'm happy to remove them! Cuts a nice 100 lines from this PR.
