From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Thu, 05 Oct 2023 23:24:44 +0000
Message-ID: <258384.rc1348098954@nixpkgs.nixlore.dev>
In-Reply-To: <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev> <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#discussion_r1348098954
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -191,6 +193,8 @@ buildNpmPackage rec {
>  }
>  ```
>  
> +In the default `installPhase` set by `buildNpmPackage`, it uses `npm pack --json --dry-run` to decide what files to install in `$out/lib/node_modules/$name/`, where `$name` is the `name` string defined in the package's `package.json`. Additionally, the  `bin` and `man` keys in `${src}`'s `package.json`, are used to decide what binaries and manpages are supposed to be installed. If these are not defined, `npm pack` may miss some files, and no binaries will be produced.

```suggestion
In the default `installPhase` set by `buildNpmPackage`, it uses `npm pack --json --dry-run` to decide what files to install in `$out/lib/node_modules/$name/`, where `$name` is the `name` string defined in the package's `package.json`. Additionally, the  `bin` and `man` keys in the source's `package.json` are used to decide what binaries and manpages are supposed to be installed. If these are not defined, `npm pack` may miss some files, and no binaries will be produced.
```

Maybe don't use `${src}` since if `sourceRoot` or `npmRoot` are set, the actual `package.json` location may be different
