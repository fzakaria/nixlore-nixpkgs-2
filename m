From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Mon, 14 Aug 2023 18:53:13 +0000
Message-ID: <246447.rc1293849564@nixpkgs.nixlore.dev>
In-Reply-To: <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1293849564
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -7,29 +7,60 @@ let
> [...]
> +      ''
> +      # optional extra settings file
> +      + lib.optionalString (cfg.extraSettingsFile != null) ''
> +        configParts+=("$(cat "${cfg.extraSettingsFile})")
> +      ''
> +      # explicitly specified hmac key file
> +      + lib.optionalString (cfg.hmacKeyFile != null) ''
> +        configParts+=("$(cat "${cfg.hmacKeyFile})")

These lines seem to have mismatch `"`'s, and you can always avoid `cat` here, and use `lib.escapeShellArgs` to have correct escaping:
```suggestion
        configParts+=("$(<${lib.escapeShellArg cfg.hmacKeyFile})")
```
