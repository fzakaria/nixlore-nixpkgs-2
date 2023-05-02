From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:13:23 +0000
Message-ID: <228422.rc1182692831@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182692831
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,176 @@
> [...]
> +            SupplementaryGroups = optionals (usesDocker) [
> +              "docker"
> +            ] ++ optionals (usesPodman) [
> +              "podman"
> +            ];
> +          } // optionalAttrs (instance.tokenFile != null) {
> +            LoadCredential = "tokenenv:${instance.tokenFile}";
> +            EnvironmentFile = "$CREDENTIALS_DIRECTORY/tokenenv";

This does not work.
`$TOKEN` isn't available in `ExecStartPre` when using this.

Not sure if `EnvironmentFile = "$CREDENTIALS_DIRECTORY` is allowed (I don't get an error though..)

This works for me:
```suggestion
            EnvironmentFile = instance.tokenFile;
```
