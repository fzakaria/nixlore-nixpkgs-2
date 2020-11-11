From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Wed, 11 Nov 2020 20:06:19 +0000
Message-ID: <94960.rc521608315@nixpkgs.nixlore.dev>
In-Reply-To: <94960.rc519671740@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev> <94960.rc519671740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#discussion_r521608315
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -148,10 +148,10 @@ in rec {
>        '');
>  
>    withGitignoreFile = patterns: root:
> -    lib.toList patterns ++ [(root + "/.gitignore")];
> +    lib.toList patterns ++ [ ".git" ] ++ [(root + "/.gitignore")];

I undid this after testing:
```
error: reading from file: Is a directory
```
because ".git" is a gitignore patter, not a path to a file to be read.
