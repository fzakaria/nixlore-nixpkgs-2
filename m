From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 21:14:04 +0000
Message-ID: <94610.rc471778541@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471778541
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> +          in if (isList oldValue) then "[ ${concatStringsSep " " oldValue} ]" else oldValue
> +        )}
> +    '') deprecations)) ++ (optional (cfg.configDir != null && (versionOlder config.system.stateVersion "20.09")) ''
> +      The attribute `services.openldap.settings` now exists, and may be more
> +      useful than `services.openldap.configDir`. If you continue to use
> +      `configDir`, ensure that `olcPidFile` is set to "/run/slapd/slapd.pid".
> +
> +      Set `system.stateVersion` to "20.09" or greater to silence this message.

`stateVersion` can't just be changed without potentially breaking other things in the process, so I don't think it's a good idea to recommend this. I think the next best way to inform users of new features is via the release notes.
