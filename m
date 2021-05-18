From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: enable tests and install documentation
Date: Tue, 18 May 2021 11:37:05 +0000
Message-ID: <122370.rc634293564@nixpkgs.nixlore.dev>
In-Reply-To: <122370.patch.37e713bf9fe6@nixpkgs.nixlore.dev>
References: <122370@nixpkgs.nixlore.dev> <122370.patch.37e713bf9fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122370#discussion_r634293564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -11,16 +20,41 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> -  postInstall = ''
> -    installShellCompletion $out/share/stgit/completion/stg.fish
> -    installShellCompletion --name stg $out/share/stgit/completion/stgit.bash
> -    installShellCompletion --name _stg $out/share/stgit/completion/stgit.zsh
> +  checkInputs = [ git perl ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
