From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Tue, 11 Apr 2023 11:19:06 +0000
Message-ID: <208363.rc1162666170@nixpkgs.nixlore.dev>
In-Reply-To: <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1162666170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -1,128 +1,220 @@
> [...]
> +      settings = mkOption {
> +        description = mdDoc ''
> +          Config options for the /etc/login.defs file, that defines
> +          the site-specific configuration for the shadow password suite.
> +          See login.defs(5) man page for available options.
> +        '';
> +        type = submodule {
> +          freeformType = settingsFormat.type;

```suggestion
          freeformType = (pkgs.formats.keyValue { }).type;
```
