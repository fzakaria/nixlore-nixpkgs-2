From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Tue, 20 Apr 2021 08:49:31 +0000
Message-ID: <119883.rc616480003@nixpkgs.nixlore.dev>
In-Reply-To: <119883.rc616165119@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.rc616165119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616480003
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> @@ -43,11 +44,11 @@ rec {
> [...]
>    findLaTeXIncludes =
> -    { rootFile
> +    { rootFile, searchPath
>      }:
>  
>      builtins.genericClosure {
> -      startSet = [{key = rootFile;}];
> +      startSet = [{key = toString rootFile;}];

This was the first time I was made aware of string contexts in Nix: I started getting errors like `cannot compare a path with a string with context`.

From what I have gathered, the problem is that in the implementation of `builtins.genericClosure` the values of `key` are compared with each other, and Nix, being a strictly typed dynamic language, sees strings with a context and ordinary strings(paths) as distinct types, and throws an error. 

I have experimentally found that explicitly casting `rootFile` to a string (calling `toString`) seems to avoid the error (at least on the inputs I have). However, I have not been able to track down exactly where and why the string context appears. Because of this, I am not entirely confident that this code will work with all seemingly valid input. 

In my estimation, casting all values of `key` to strings explicitly (calling `toString`) should work in all cases since `key` will always be the same type. This is the reason I expressed my doubts in the comment: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616079867.
