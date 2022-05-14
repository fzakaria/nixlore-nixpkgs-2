From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sat, 14 May 2022 23:01:29 +0000
Message-ID: <173059.rc873083353@nixpkgs.nixlore.dev>
In-Reply-To: <173059.rc873076995@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev> <173059.rc873076995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#discussion_r873083353
X-GitHub-Login: Julow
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

Is this possible ? I thought store paths were shell safe and if I try, I get this error:

```
error: store path '2ali0qarp8ym6q67abkqiggdyli9ffvz-a b' contains illegal character ' '
(use '--show-trace' to show detailed location information)
```

This attr should only be a path, anything else wouldn't be accessible from the build script, this should be a checked.
