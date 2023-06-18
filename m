From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Sun, 18 Jun 2023 16:29:59 +0000
Message-ID: <236850.rc1233335265@nixpkgs.nixlore.dev>
In-Reply-To: <236850.rc1233335034@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev> <236850.rc1233335034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#discussion_r1233335265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.";
> +    homepage = "https://github.com/git-ecosystem/git-credential-manager";
> +    license = with licenses; [ mit ];
> +    platforms = with platforms; [ linux darwin ];

No, it isn't

```
       error: Package ‘git-credential-manager-2.1.2’ in /nix/store/17jvfrx5c9clfv5zzl0qgk5i93szzj9i-source/pkgs/applications/version-management/git-credential-manager/default.nix:42 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [ ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
