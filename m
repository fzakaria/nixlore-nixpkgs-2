From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-bug: tweaks; git-bug-migration: init at 0.3.4
Date: Fri, 06 Jan 2023 14:57:36 +0000
Message-ID: <202095.rc1063503349@nixpkgs.nixlore.dev>
In-Reply-To: <202095.patch.c4682d250d67@nixpkgs.nixlore.dev>
References: <202095@nixpkgs.nixlore.dev> <202095.patch.c4682d250d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202095#discussion_r1063503349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-bug/default.nix b/pkgs/applications/version-management/git-bug/default.nix
> @@ -14,29 +14,31 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    doCheck = false;
>  
> +  excludedPackages = [ "doc" "misc" ];
> +
>    ldflags = [
>      "-X github.com/MichaelMure/git-bug/commands.GitCommit=${rev}"

```suggestion
    "-X github.com/MichaelMure/git-bug/commands.GitCommit=v${version}"
```
