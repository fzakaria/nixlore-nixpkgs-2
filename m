From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Sun, 14 Aug 2022 08:02:35 +0000
Message-ID: <182189.rc945247091@nixpkgs.nixlore.dev>
In-Reply-To: <182189.rc945176265@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev> <182189.rc945176265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#discussion_r945247091
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -213,17 +244,28 @@ in
>                if [[ -e "$STATE_DIRECTORY/${newConfigTokenFilename}" ]]; then
>                  echo "Configuring GitHub Actions Runner"
> 
> -                token=$(< "$STATE_DIRECTORY"/${newConfigTokenFilename})
> -                RUNNER_ROOT="$STATE_DIRECTORY" ${cfg.package}/bin/config.sh \

This was an error from the start. I cannot really recall what was my reasoning then but I probably tried to keep as much data as possible in the runtime directory (which Systemd removes on service stop). It didn't matter until introducing ephemeral mode as the runner didn't use the `RUNNER_ROOT` path to address files during runtime.
