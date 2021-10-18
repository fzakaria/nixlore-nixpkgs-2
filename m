From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: 3.3.0 -> 3.4.1
Date: Mon, 18 Oct 2021 13:42:36 +0000
Message-ID: <141307.rc730935203@nixpkgs.nixlore.dev>
In-Reply-To: <141307.patch.4c7bf71d8e1d@nixpkgs.nixlore.dev>
References: <141307@nixpkgs.nixlore.dev> <141307.patch.4c7bf71d8e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141307#discussion_r730935203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -33,16 +33,15 @@ buildPythonApplication rec {
>      installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh
>    '';
>  
> +  postInstallCheck = ''
> +    git init
> +    test "$($out/bin/git-machete version)" = "git-machete version ${version}"

Whats wrong with [ or [[? Everyone knows these which is not true about test.
