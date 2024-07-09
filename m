From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Reference packages directly in `allowUnfreePredicate`
Date: Tue, 09 Jul 2024 07:39:35 +0000
Message-ID: <232324.rc1669916441@nixpkgs.nixlore.dev>
In-Reply-To: <232324.patch.d851ded4cc84@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev> <232324.patch.d851ded4cc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324#discussion_r1669916441
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -100,14 +100,14 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> -      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
> -        "roon-server"
> -        "vscode"
> -      ];
> +      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
> +        roon-server
> +        vscode-fhs
> +      ]);

I'm maybe overlooking something, but how do we access `vscode-fhs` in the `allowUnfreePredicate` before we've created a Nixpkgs instance?
