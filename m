From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Sat, 06 May 2023 14:57:33 +0000
Message-ID: <228422.rc1186708104@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1186708104
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,211 @@
> [...]
> +              ]
> +            '';
> +            description = lib.mdDoc ''
> +              Labels used to map jobs to their runtime environment. Changing these
> +              labels currently requires a new registration token.
> +
> +              Many common actions require bash or nodejs, as well as a filesystem
> +              that follows the filesystem hierarchy standard.

_Just a comment/pointer for other reviewers:_

An example where FHS is hardcoded is
https://gitea.com/gitea/act/src/commit/a18648ee7359dbff7a8d3f022270874b840039fa/pkg/runner/run_context.go#L306

The original `act` repo on GitHub, on the other hand, does not hardcode it :'(
https://github.com/nektos/act/blob/aa212773804561eaee04c3b4a7d9399dfbb9cad1/pkg/runner/run_context.go#L273
