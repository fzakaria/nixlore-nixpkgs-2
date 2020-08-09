From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 09 Aug 2020 10:28:29 +0000
Message-ID: <94610.rc467565791@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc467559386@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc467559386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r467565791
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +351,156 @@ in
> [...]
> +        { old = "suffix"; new = "children.\"cn={1}${cfg.database}\".attrs.suffix"; }
> +        { old = "dataDir"; new = "children.\"cn={1}${cfg.database}\".attrs.olcDbDirectory"; }
> +        { old = "rootdn"; new = "children.\"cn={1}${cfg.database}\".attrs.olcRootDN"; }
> +        { old = "rootpw"; new = "children.\"cn={1}${cfg.database}\".attrs.olcRootPW"; }
> +        { old = "rootpwFile";
> +          new = "children.\"cn={1}${cfg.database}\".attrs.olcRootPW";
> +          newValue = "{ path = \"${cfg.rootpwFile}\"; }";
> +          note = "The file should contain only the password (without \"roootpw \" as before)"; }

Ooops. Fixed.
