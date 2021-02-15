From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 21:37:39 +0000
Message-ID: <112322.rc576436619@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576346753@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576346753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576436619
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}"; # DynamicUser means we don't know which user needs access to this file. Therefore let systemd handle this.
> +
> +          ExecStart = [
> +            ""
> +            ''${pkgs.step-ca}/bin/step-ca /etc/smallstep-ca.json --password-file ''${CREDENTIALS_DIRECTORY}/intermediate_password''
> +          ]; # override upstream
> +          ExecReload = [ "" "${pkgs.coreutils}/bin/kill -HUP $MAINPID" ]; # override upstream

@aanderse https://github.com/NixOS/nixpkgs/pull/112322/files#diff-92af97bdaab3e0156ca22f8ba3be2ad003e7fd5050b1ff8f8fa5fafcfab33f30R31 is this what you meant?
