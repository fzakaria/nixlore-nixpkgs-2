From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sat, 20 Aug 2022 22:23:08 +0000
Message-ID: <186325.rc950749299@nixpkgs.nixlore.dev>
In-Reply-To: <186325.patch.9fd2b544ac77@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev> <186325.patch.9fd2b544ac77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#discussion_r950749299
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -279,10 +285,13 @@ stdenv.mkDerivation rec {
>      wrap Runner.Listener
>      wrap Runner.PluginHost
>      wrap Runner.Worker
> -    wrap run.sh
> -    wrap env.sh
> +    wrap run.sh --run 'export RUNNER_ROOT=''${RUNNER_ROOT:-$HOME/.github-runner}'

```suggestion
    wrap run.sh --set-default 'RUNNER_ROOT' '$HOME/.github-runner'
```
