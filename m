From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 17:01:17 +0000
Message-ID: <228422.rc1182817136@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1182817136
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +      # TODO: container runtime asserts
> +      # - docker or podman enabled
> +      # - podman dockerSocket enabled, when podman is enabled
> +    in  [ {
> +      assertion = any tokenXorTokenFile (attrValues cfg.instances);
> +      message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
> +    } ];

Assertions are a TODO
