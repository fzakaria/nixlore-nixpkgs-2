From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 14:24:32 +0000
Message-ID: <112322.rc576860826@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576860826
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +          ConditionFileNotEmpty = ""; # override upstream
> +        };
> +        serviceConfig = {
> +          Environment = ""; # override upstream
> +          WorkingDirectory = ""; # override upstream
> +          ReadWriteDirectories = ""; # override upstream
> +
> +          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}"; # DynamicUser means we don't know which user needs access to this file. Therefore let systemd handle this.

Same here.
```suggestion
          # LocalCredentials handles file permission problems arising from the
          # use of DynamicUser.
          LoadCredential =
            lib.OptionalString (cfg.intermediatePasswordFile != null)
            "intermediate_password:${cfg.intermediatePasswordFile}";
```
