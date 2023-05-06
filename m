From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 13:36:38 +0000
Message-ID: <201907.rc1186698811@nixpkgs.nixlore.dev>
In-Reply-To: <201907.rc1186697690@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.rc1186697690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1186698811
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -3,23 +3,46 @@
> [...]
> -    [INCLUDES]
> +  configFormat = pkgs.formats.ini {
> +    mkKeyValue = generators.mkKeyValueDefault { } " = ";
> +  };
>  
> -    before = paths-nixos.conf
> +  mkJailConfig = name: attrs:
> +    optionalAttrs (name != "DEFAULT") { inherit (attrs) enabled; } //

Or better yet: `readOnly = name == "DEFAULT";` in the `enabled` option (where `name` is taken from the submodule arguments).
