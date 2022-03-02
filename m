From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Wed, 02 Mar 2022 13:26:13 +0000
Message-ID: <162479.rc817688043@nixpkgs.nixlore.dev>
In-Reply-To: <162479.rc817685533@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev> <162479.rc817685533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#discussion_r817688043
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -184,6 +184,25 @@ in
> [...]
> +
> +          Note that this merging will result in overwriting options which are
> +          set declaratively.
> +
> +          if <option>services.mattermost.mutableConfig"</option>
> +          is set to <literal>true</literal>, then this option has no effect.
> +        '';
> +      };

Unit further down would need, but I can't suggest the change there.
```nix
 EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
```
