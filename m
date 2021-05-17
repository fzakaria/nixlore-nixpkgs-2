From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: enable tests and install documentation
Date: Mon, 17 May 2021 23:26:15 +0000
Message-ID: <122370.rc633928803@nixpkgs.nixlore.dev>
In-Reply-To: <122370.patch.37e713bf9fe6@nixpkgs.nixlore.dev>
References: <122370@nixpkgs.nixlore.dev> <122370.patch.37e713bf9fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122370#discussion_r633928803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -11,16 +20,41 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  checkFlags = [ "PERL_PATH=${perl}/bin/perl" ];
> +
> +  installTargets = [ "install" "install-doc" ];
> +  postInstall = ''
> +    installShellCompletion --cmd stg \
> +      $out/share/stgit/completion/stg.fish \
> +      $out/share/stgit/completion/stgit.bash \
> +      $out/share/stgit/completion/stgit.zsh

```suggestion
      --shell fish $out/share/stgit/completion/stg.fish \
      --shell bash $out/share/stgit/completion/stgit.bash \
      --shel zsh $out/share/stgit/completion/stgit.zsh
```
