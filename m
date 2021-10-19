From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: 3.3.0 -> 3.4.1
Date: Tue, 19 Oct 2021 20:48:39 +0000
Message-ID: <141307.rc732232938@nixpkgs.nixlore.dev>
In-Reply-To: <141307.rc730935203@nixpkgs.nixlore.dev>
References: <141307@nixpkgs.nixlore.dev> <141307.rc730935203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141307#discussion_r732232938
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

by bashism I just meant non-posix, and it's ok to have them. but it really just comes down to personal preference and I really don't think there is any difference at all between `[` and `test`
