From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 22:13:10 +0000
Message-ID: <157046.rc794040621@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794040621
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +    systemd.services.headscale = {
> +      description = "headscale coordination server for Tailscale";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      script = ''
> +        ${optionalString (cfg.database.passwordFile != null) ''
> +        HEADSCALE_DB_PASS="$(head -n1 ${cfg.database.passwordFile})"

```suggestion
          HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.database.passwordFile})"
```
common indentation in `''`-delimited strings is deleted, so it pays to indent according to structure :)

this (and the next variable) aren't exported. is that intentional?
