From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 15:29:11 +0000
Message-ID: <228422.rc1182712075@nixpkgs.nixlore.dev>
In-Reply-To: <228422.rc1182692831@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.rc1182692831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182712075
X-GitHub-Login: mweinelt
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

>  $TOKEN isn't available in ExecStartPre when using this.

I kinda expected that to be fixed by now. https://github.com/systemd/systemd/issues/19604

Should be part of systemd v252.

I have no strong opinion about using `LoadCredential`, since what it transports is a single use token.
