From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: add runtimeInputs
Date: Tue, 01 Nov 2022 11:49:53 +0000
Message-ID: <198048.rc1010344812@nixpkgs.nixlore.dev>
In-Reply-To: <198048.rc1010337464@nixpkgs.nixlore.dev>
References: <198048@nixpkgs.nixlore.dev> <198048.rc1010337464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198048#discussion_r1010344812
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/chart-testing/default.nix b/pkgs/applications/networking/cluster/helm/chart-testing/default.nix
> @@ -36,8 +48,19 @@ buildGoModule rec {
> [...]
>        --zsh <($out/bin/ct completion zsh) \
>        --fish <($out/bin/ct completion fish) \
> +
> +    wrapProgram $out/bin/ct --prefix PATH : ${lib.makeBinPath runtimeInputs}
>    '';
> 
> +  runtimeInputs = [
> +    coreutils

I borrowed this from https://github.com/NixOS/nixpkgs/blob/3357d39dc0c3ee6d4741a69c0921ae8957ea4ea1/pkgs/tools/networking/tinystatus/default.nix#L33, and this seems like the only sane way to allow customers to override `runtimeInputs` (say I need to provide a custom version of `kubectl`); is there a better way?
