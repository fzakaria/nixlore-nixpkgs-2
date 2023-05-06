From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Sat, 06 May 2023 14:53:49 +0000
Message-ID: <228422.rc1186707644@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1186707644
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,211 @@
> [...]
> +          };
> +          path = with pkgs; [
> +            coreutils
> +          ] ++ lib.optionals wantsHost [
> +            # Existing actions generally require bash and/or nodejs
> +            bash
> +            nodejs
> +          ];


Unfortunately, the extremely common
```
uses: actions/checkout@v3
```

Action not only requires `node` and `bash`, but also `git` in its `$PATH`.

`services.github-runner` has some more things in its `$PATH`:
https://github.com/NixOS/nixpkgs/blob/3e313808bd2e0a0669430787fb22e43b2f4bf8bf/nixos/modules/services/continuous-integration/github-runner/service.nix#L38-L46

No idea which Actions need `gnutar` and `gzip` though /shrug.

But I like the `cfg.extraPackages` from `services.github-runner`. Looks sensible to me.

Might be worth copying. But could be deferred to another PR some time in the future.
Up to you -- not blocking :)
