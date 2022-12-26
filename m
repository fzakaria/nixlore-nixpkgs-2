From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Mon, 26 Dec 2022 21:23:50 +0000
Message-ID: <201907.rc1057347260@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1057347260
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -3,23 +3,26 @@
> [...]
> -  jailConf = pkgs.writeText "jail.local" ''
> -    [INCLUDES]
> +  configFormat = pkgs.formats.ini { };
>  
> -    before = paths-nixos.conf
> +  mkJailConfig = (name: attrs:
> +    (optionalAttrs (name != "DEFAULT") { enabled = attrs.enabled; } // (optionalAttrs (attrs.filter != null) { filter = name; }) // attrs.settings)
> +  );

Needs less `()` and more `\n`.

```suggestion
  mkJailConfig = name: attrs:
    optionalAttrs (name != "DEFAULT") { enabled = attrs.enabled; } //
    optionalAttrs (attrs.filter != null) { filter = name; } //
    attrs.settings;
```
