From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 16:03:19 +0000
Message-ID: <210666.rc1081486268@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081486268
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +      options.enabled = mkOption {
> +        default = false;
> +        type = bool;
> +        description = mdDoc ''
> +          Whether to execute this wake-up check.
> +        '';
> +      };

```suggestion
      options.enabled = mkEnableOption (mdDoc "this wake-up check");
```
while the text won't be exactly the same it's probably close enough, and keeps the `enabled` text consistent with most of the rest of the system
