From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Sun, 10 Jan 2021 16:12:19 +0000
Message-ID: <107182.rc554588486@nixpkgs.nixlore.dev>
In-Reply-To: <107182.rc554562115@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.rc554562115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r554588486
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/default.nix b/pkgs/development/libraries/bashup-events/default.nix
> @@ -0,0 +1,6 @@
> +{ callPackage }:
> +
> +{
> +  bashup-events32 = callPackage ./3.2.nix { };

I tried this when I was splitting them out previously, but it doesn't look like nixpkgs-review follows the pattern:
```console
$ nix run nixpkgs#nixpkgs-review rev HEAD
...
$ nix-env -f /Users/abathur/.cache/nixpkgs-review/rev-a4c89401cfb87a1c70a0731577fece7c62752d9e/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing to be built.
$ nix-shell /Users/abathur/.cache/nixpkgs-review/rev-a4c89401cfb87a1c70a0731577fece7c62752d9e/shell.nix
```

I know it would work, but 2 assumptions led me to keep the current form:
1. nixpkgs-review compatibility will pay better ongoing dividends than whatever efficiency comes from dropping the extra file
2. if it confuses nixpkgs-review, it might also confuse ofborg
