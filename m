From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 14:20:49 +0000
Message-ID: <112322.rc576858194@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576858194
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +          ReadWriteDirectories = ""; # override upstream
> +
> +          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}"; # DynamicUser means we don't know which user needs access to this file. Therefore let systemd handle this.
> +
> +          ExecStart = [
> +            ""
> +            ''${pkgs.step-ca}/bin/step-ca /etc/smallstep-ca.json --password-file ''${CREDENTIALS_DIRECTORY}/intermediate_password''
> +          ]; # override upstream

Handle the case where `cfg.intermediatePasswordFile` is `null`.
```suggestion
          ExecStart = [
            "" # override upstream
            ("${pkgs.step-ca}/bin/step-ca /etc/ca.json"
              + optionalString (cfg.intermediatePasswordFile != null)
              " --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password")
          ];
```
