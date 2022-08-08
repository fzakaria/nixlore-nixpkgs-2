From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Mon, 08 Aug 2022 08:59:08 +0000
Message-ID: <185147.c1207854741@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#issuecomment-1207854741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a plain shell function similar to `wrapProgram` that you can call in the package `postInstall` would be nice. Something like
> 
> ```
> postInstall = ''
>   wrapJavaProgram \
>     --jar $out/share/java/foo.jar
> '';
> ```
> 
> Could support options such as `--java` for path to Java interpreter, `--output` to override the output path in `/bin`, etc.

Yeah, this is also an option. Would still need be inject using a hook though, and at that point I would be more inclined of having a default `postInstall` implementation so I can pass arguments using Nix instead of Shell. Maybe:

```nix
{ stdenv, jre, wrapJarHook }:
stdenv.mkDerivation {
  nativeBuildInputs = [ wrapJarHook ];
  wrapJavaCommandArgs = [ "--something" ];
}
```

But I think it can go either way and also just exposing the shell function is also fine.
