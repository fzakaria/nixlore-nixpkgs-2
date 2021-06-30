From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flavours: 0.4.0 -> 0.5.0
Date: Wed, 30 Jun 2021 01:36:27 +0000
Message-ID: <128558.rc661068933@nixpkgs.nixlore.dev>
In-Reply-To: <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
References: <128558@nixpkgs.nixlore.dev> <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128558#discussion_r661068933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
> @@ -1,20 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/flavours --completions bash > flavours.bash
> +    $out/bin/flavours --completions fish > flavours.fish
> +    $out/bin/flavours --completions zsh > _flavours
> +    installShellCompletion --zsh _flavours --fish flavours.fish --bash flavours.bash

```suggestion
    installShellCompletion --cmd flavours \
      --zsh <($out/bin/flavours --completions zsh) \
      --fish <($out/bin/flavours --completions fish) \
      --bash <($out/bin/flavours --completions bash)
```
