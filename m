From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Thu, 01 Sep 2022 13:43:02 +0000
Message-ID: <189269.rc960672782@nixpkgs.nixlore.dev>
In-Reply-To: <189269.rc960634654@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.rc960634654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r960672782
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cfg = config.services.ntfy-sh;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +
> +{
> +  options.services.ntfy-sh = {
> +    enable = mkEnableOption "[ntfy-sh](https://ntfy.sh), a push notification service";

in current master `mkEnableOption` only accepts unadorned docbook strings, but once #188993 is merged it'll accept `mdDoc` strings as well. for now the link needs to be docbook or omitted (which wouldn't be too bad since there's already a package that links to the site)

**edit:** #188993 has been merged, so this could be
```
mkEnableOption (mdDoc "[ntfy-sh](https://ntfy.sh), a push notification service")
```
