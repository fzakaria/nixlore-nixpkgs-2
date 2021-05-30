From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:33:36 +0000
Message-ID: <123896.rc642085220@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc642084220@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc642084220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642085220
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/pantalaimon-options.nix b/nixos/modules/services/matrix/pantalaimon-options.nix
> @@ -0,0 +1,118 @@
> [...]
> +      description = ''
> +        Set the log level of the daemon.
> +      '';
> +    };
> +
> +    notifications = mkOption {
> +      type = types.bool;
> +      default = true;

Currently in progress of changing it, I've removed the `headless` option and the `notifications`, `useKeyring` and `ignoreVerifications` and set the values in the generated config in `mkConfigFile` for by-default headless operation like 

```nix
{}: recursiveUpdate {
# ...
    SSL = instanceConfig.ssl;

    # Set some settings to prevent user interaction for headless operation
    IgnoreVerification = true;
    Notifications = false;
    UseKeyring = false;
} instanceConfig.extraSettings
```

which can be overridden with the `extraSettings` attribute, if needed.
