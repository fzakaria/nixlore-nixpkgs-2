From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Sat, 13 Aug 2022 18:20:30 +0000
Message-ID: <182189.rc945176265@nixpkgs.nixlore.dev>
In-Reply-To: <182189.patch.42d4bc0ca7eb@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev> <182189.patch.42d4bc0ca7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#discussion_r945176265
X-GitHub-Login: winterqt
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

Was the mismatch between this command being run and the one set in `environment` were causing issues? (Seems odd that it would ever work in the first place if that's the case, but hey, edge cases!)

As the original author of this module, why did you mismatch these two in the first place? Was it a typo, or was there some underlying reason?
