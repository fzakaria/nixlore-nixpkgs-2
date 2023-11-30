From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Thu, 30 Nov 2023 23:02:39 +0000
Message-ID: <238711.rc1411392908@nixpkgs.nixlore.dev>
In-Reply-To: <238711.patch.1769cf416ed5@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.patch.1769cf416ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411392908
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
> @@ -16,94 +20,87 @@
> [...]
>      mv $out/share/terminfo $terminfo/share/
> +    installShellCompletion --zsh $out/share/contour/shell-integration/shell-integration.zsh
> +    installShellCompletion --fish $out/share/contour/shell-integration/shell-integration.fish
> +  '' + ''
>      echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
>    '';
> 
>    passthru.tests.test = nixosTests.terminal-emulators.contour;

```
error: attribute 'contour' missing

       at /dev/shm/nixpkgs-review/pr-238711/nixpkgs/pkgs/applications/terminal-emulators/contour/default.nix:96:25:

           95|
           96|   passthru.tests.test = nixosTests.terminal-emulators.contour;
             |                         ^
           97|
```

It seems `nixos/tests/terminal-emulators.nix` is missing an entry.
