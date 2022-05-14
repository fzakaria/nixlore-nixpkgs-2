From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sat, 14 May 2022 21:35:52 +0000
Message-ID: <173059.rc873076995@nixpkgs.nixlore.dev>
In-Reply-To: <173059.patch.4acd65ce956a@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev> <173059.patch.4acd65ce956a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#discussion_r873076995
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -477,7 +477,7 @@ rec {
>        cd $out
>        ${lib.concatMapStrings (x: ''
>            mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
> -          ln -s ${lib.escapeShellArg x.path} ${lib.escapeShellArg x.name}
> +          ln -s ${x.path} ${lib.escapeShellArg x.name}

```suggestion
          ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
```
otherwise this is unsafe with paths in derivations that contain shell special characters
