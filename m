From: "wader" <wader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fq: 0.0.4 -> 0.0.6
Date: Tue, 22 Mar 2022 08:40:29 +0000
Message-ID: <165213.c1074884168@nixpkgs.nixlore.dev>
In-Reply-To: <165213@nixpkgs.nixlore.dev>
References: <165213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165213#issuecomment-1074884168
X-GitHub-Login: wader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wader build failure with log
> 
> ```
> Building subPackage ./dev
> text/template/parse
> text/template
> github.com/wader/fq/dev
> # github.com/wader/fq/dev
> dev/tmpl.go:36:6: main redeclared in this block
>         /private/tmp/nix-build-fq-0.0.6.drv-0/source/dev/fuzzbytes.go:12:6: previous declaration
> ```

Could it be that nix builds packages `./...` (all sub packages)? possible to change it to just build `.`? There are some go-files in `dev` and `doc` that are dev-time tools and example code so not used to at build-time. I guess in the current 0.0.4 build a `dev` binary will gets built also as there was only one go-file with a main function in the dev-directory?

Alternatively we could add ignore build tag somehow but could maybe be a bit inconvenient with IDE:s etc.

Any other possibilites?
