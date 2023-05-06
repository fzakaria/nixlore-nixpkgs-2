From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 13:31:46 +0000
Message-ID: <201907.rc1186698312@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1186698312
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -3,23 +3,46 @@
> [...]
> +        { INCLUDES.before = "paths-nixos.conf"; } // (mapAttrs mkJailConfig attrsJails)
> +      );
> +    in
> +    if strJails == { } then
> +      configFile
> +    else
> +      pkgs.writeText "jail.local" (concatStringsSep "\n"
> +        ([ builtins.readFile configFile ] ++ (attrValues (mapAttrs

This looks like IFD to me. Let's use `pkgs.concatText "jail.local" [ configFile (the other thing) ]` instead.
