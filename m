From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: add runtimeInputs
Date: Wed, 02 Nov 2022 22:40:15 +0000
Message-ID: <198048.rc1012356165@nixpkgs.nixlore.dev>
In-Reply-To: <198048.rc1010337464@nixpkgs.nixlore.dev>
References: <198048@nixpkgs.nixlore.dev> <198048.rc1010337464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198048#discussion_r1012356165
X-GitHub-Login: SuperSandro2000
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

IIRC that will not work in the current form. It could be done by overwriting the inputs or using finalAttrs which is overkill here.

In the linked file it should work the same. runtimeInputs is only a thing in like https://github.com/NixOS/nixpkgs/blob/553516eb85cf31ff88506ba37a8d54fa63c24c09/doc/builders/trivial-builders.chapter.md#writeshellapplication-trivial-builder-writeshellapplication or probably some other wrappers but not mkDerivation.
