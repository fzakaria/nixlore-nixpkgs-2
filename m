From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arcanist: generate & install bash-completion
Date: Tue, 11 May 2021 16:00:54 +0000
Message-ID: <122596.rc630315683@nixpkgs.nixlore.dev>
In-Reply-To: <122596.patch.f807c009d1a7@nixpkgs.nixlore.dev>
References: <122596@nixpkgs.nixlore.dev> <122596.patch.f807c009d1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122596#discussion_r630315683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
> @@ -49,6 +50,10 @@ stdenv.mkDerivation {
>  
>      ${makeArcWrapper "arc"}
>      ${makeArcWrapper "phage"}
> +
> +    $out/bin/arc shell-complete --generate --
> +    installShellCompletion --bash --name arc $out/libexec/arcanist/support/shell/rules/bash-rules.sh
> +    installShellCompletion --bash --name phage $out/libexec/arcanist/support/shell/rules/bash-rules.sh

```suggestion
    installShellCompletion --cmd arc --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
    installShellCompletion --cmd phage --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
```
