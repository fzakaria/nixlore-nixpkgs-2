From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripgrep: Add installCheckPhase
Date: Thu, 18 Feb 2021 18:16:01 +0000
Message-ID: <113621.rc578643952@nixpkgs.nixlore.dev>
In-Reply-To: <113621.patch.8e6c5f1951f2@nixpkgs.nixlore.dev>
References: <113621@nixpkgs.nixlore.dev> <113621.patch.8e6c5f1951f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113621#discussion_r578643952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -37,6 +37,13 @@ rustPlatform.buildRustPackage rec {
>      installShellCompletion --zsh complete/_rg
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    file="$(mktemp)"
> +    echo "abc\nbcd\ncde" > "$file"
> +    $out/bin/rg -N 'bcd' "$file" && $out/bin/rg -N 'cd' "$file"

```suggestion
    $out/bin/rg -N 'bcd' "$file"
    $out/bin/rg -N 'cd' "$file"
```
