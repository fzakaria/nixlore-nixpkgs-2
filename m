From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sat, 20 Aug 2022 22:23:42 +0000
Message-ID: <186325.rc950749318@nixpkgs.nixlore.dev>
In-Reply-To: <186325.patch.9fd2b544ac77@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev> <186325.patch.9fd2b544ac77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#discussion_r950749318
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -279,10 +285,13 @@ stdenv.mkDerivation rec {
> [...]
>      wrap Runner.Worker
> -    wrap run.sh
> -    wrap env.sh
> +    wrap run.sh --run 'export RUNNER_ROOT=''${RUNNER_ROOT:-$HOME/.github-runner}'
> +    wrap env.sh --run 'cd $RUNNER_ROOT'
>  
> -    wrap config.sh --prefix PATH : ${lib.makeBinPath [ glibc.bin ]}
> +    wrap config.sh --run 'export RUNNER_ROOT=''${RUNNER_ROOT:-$HOME/.github-runner}' \

```suggestion
    wrap config.sh --set-default 'RUNNER_ROOT' '$HOME/.github-runner' \
```
