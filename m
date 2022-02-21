From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: updates to 3.7.2
Date: Mon, 21 Feb 2022 21:51:12 +0000
Message-ID: <160223.rc811445303@nixpkgs.nixlore.dev>
In-Reply-To: <160223.rc807342536@nixpkgs.nixlore.dev>
References: <160223@nixpkgs.nixlore.dev> <160223.rc807342536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160223#discussion_r811445303
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -22,19 +22,37 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  checkInputs = [ git stestr ];
> +  checkInputs = [ git pytest ];
>  
> +  ### Maybe not needed at all? since `python setup.py test` is executed anyway?

Yes, it looks like the `postCheck` hook can go away.
