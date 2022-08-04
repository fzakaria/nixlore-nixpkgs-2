From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 20:26:25 +0000
Message-ID: <185147.c1205732917@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#issuecomment-1205732917
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not completely against this, but wouldn't it be better to have it as a build hook instead thinking ?
> 
> I feel like this adds too little to be really useful, and if you need something more complex you will end up wrapping anyway, where in a build hook we could just use it as part of `stdenv.mkDerivation` instead.

BTW, how I imagine this as a build hook:

```nix
{ stdenv, jre, wrapJarHook }:
stdenv.mkDerivation {
  javaExecutable = "${jre}/bin/java"; # default
  jar = "${placeholder ''out''}/bin/${pname}"; # default
  nativeBuildInputs = [ wrapJarHook ];
  makeWrapperArgs = [ "--something" ];
}
```

The advantage of the above is that it is composable, e.g.: we can build the `jar` from source and wrap it, while the current approach assumes the `jar` is always coming from a binary build.
