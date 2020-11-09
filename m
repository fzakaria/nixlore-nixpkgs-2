From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Mon, 09 Nov 2020 09:41:56 +0000
Message-ID: <94960.rc519672920@nixpkgs.nixlore.dev>
In-Reply-To: <94960.patch.a5a383a389bf@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev> <94960.patch.a5a383a389bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#discussion_r519672920
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -148,10 +148,10 @@ in rec {
> [...]
>  
>    withGitignoreFile = patterns: root:
> -    lib.toList patterns ++ [(root + "/.gitignore")];
> +    lib.toList patterns ++ [ ".git" ] ++ [(root + "/.gitignore")];
>  
>    withRecursiveGitignoreFile = patterns: root:
> -    lib.toList patterns ++ [(compileRecursiveGitignore root)];
> +    lib.toList patterns ++ [ ".git" ] ++ [(compileRecursiveGitignore root)];

Here it makes sense like this :+1:
