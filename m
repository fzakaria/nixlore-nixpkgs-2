From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Sun, 27 Nov 2022 20:15:48 +0000
Message-ID: <201972.rc1033003747@nixpkgs.nixlore.dev>
In-Reply-To: <201972.patch.bf2536b67903@nixpkgs.nixlore.dev>
References: <201972@nixpkgs.nixlore.dev> <201972.patch.bf2536b67903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201972#discussion_r1033003747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -1,49 +1,39 @@
> [...]
> -  nativeBuildInputs = [ installShellFiles ];
> +  preBuild = ''
> +    ${go-mockery}/bin/${go-mockery.meta.mainProgram} --dir=src/ --all --keeptree
> +  '';
>  
>    postInstall = ''
>      go run main.go --generate-man-page > ${pname}.1
>      installManPage ${pname}.1

```suggestion
    go run main.go --generate-man-page > git-team.1
    installManPage git-team.1
```
