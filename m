From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: 3.3.0 -> 3.4.1
Date: Mon, 18 Oct 2021 13:46:10 +0000
Message-ID: <141307.rc730938611@nixpkgs.nixlore.dev>
In-Reply-To: <141307.rc730935203@nixpkgs.nixlore.dev>
References: <141307@nixpkgs.nixlore.dev> <141307.rc730935203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141307#discussion_r730938611
X-GitHub-Login: figsoda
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

just personal preference, i usually use `[` and `[[` in if statements
also `[[` is bashism, so `[` should probably be preferred over `[[`
