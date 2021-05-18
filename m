From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: enable tests and install documentation
Date: Tue, 18 May 2021 09:06:02 +0000
Message-ID: <122370.rc634189724@nixpkgs.nixlore.dev>
In-Reply-To: <122370.rc633928803@nixpkgs.nixlore.dev>
References: <122370@nixpkgs.nixlore.dev> <122370.rc633928803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122370#discussion_r634189724
X-GitHub-Login: jshholland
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

Done, thanks!
