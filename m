From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glab: install shell completions
Date: Fri, 15 Apr 2022 16:21:40 +0000
Message-ID: <168166.rc851359626@nixpkgs.nixlore.dev>
In-Reply-To: <168166.patch.97b3200ea465@nixpkgs.nixlore.dev>
References: <168166@nixpkgs.nixlore.dev> <168166.patch.97b3200ea465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168166#discussion_r851359626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
> @@ -24,6 +24,16 @@ buildGoModule rec {
> [...]
> +
> +  postInstall =
> +    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
> +      for shell in bash zsh fish; do
> +        $out/bin/glab completion -s $shell > glab.$shell
> +        installShellCompletion glab.$shell
> +      done
> +    '';

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
    installShellCompletion --cmd glab \
      --bash <($out/bin/glab completion -s bash) \
      --fish <($out/bin/glab completion -s fish) \
      --zsh <($out/bin/glab completion -s zsh)
  '';
```
