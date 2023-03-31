From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 07:34:30 +0000
Message-ID: <224008.rc1154119609@nixpkgs.nixlore.dev>
In-Reply-To: <224008.rc1153989599@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev> <224008.rc1153989599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#discussion_r1154119609
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -34,13 +35,21 @@ let
> [...]
>          # remove all plugins, they are part of the main binary now
>          for i in $out/bin/*; do
>            if [[ $(basename $i) != terraform ]]; then
>              rm "$i"
>            fi
>          done
> +
> +        installShellCompletion --bash --name terraform $completionBashPath

I'm sorry, I'm withdrawing my suggestion, your suggestion (`installShellCompletion --bash --name terraform <(echo "complete -C terraform terraform")`) works fine.

`<(cmd)` redirects the output of `cmd` as fifo as an argument, whereas `<<<` pass a string as a stdin which doesn't work with installShellCompletion
