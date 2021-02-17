From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Wed, 17 Feb 2021 12:02:51 +0000
Message-ID: <112322.rc577555390@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577555390
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +          ReadWriteDirectories = ""; # override upstream
> +
> +          # LocalCredentials handles file permission problems arising from the use of DynamicUser.
> +          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}";
> +
> +          ExecStart = [
> +            "" # override upstream
> +            "${cfg.package}/bin/step-ca /etc/smallstep-ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"

Same here.

```suggestion
            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
```
