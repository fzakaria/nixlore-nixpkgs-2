From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: add runtimeInputs
Date: Wed, 02 Nov 2022 22:44:35 +0000
Message-ID: <198048.rc1012358379@nixpkgs.nixlore.dev>
In-Reply-To: <198048.rc1010337464@nixpkgs.nixlore.dev>
References: <198048@nixpkgs.nixlore.dev> <198048.rc1010337464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198048#discussion_r1012358379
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

sgtm; so there is no way to make a trivially overridable thing, shame
