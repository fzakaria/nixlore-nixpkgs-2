From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:42:38 +0000
Message-ID: <113661.c859522089@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859522089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me code like
> 
> ```
>     if sharedLibraryLoader == null then null
>     else if targetPlatform.libc == "musl" then "${sharedLibraryLoader}/lib/ld-musl-*"
>     else if (targetPlatform.libc == "bionic" && targetPlatform.is32bit) then "/system/bin/linker"
>     ```
> ```
> 
> is easy to understand even for somebody who isn't very familiar with Nix or nixpkgs.lib. OTOH, I have trouble figuring out code like
> 
> ```
>   defaultVersion = with versions; switch [ coq.coq-version ssreflect.version ] [
>       { cases = [ "8.13" preds.true  ]; out = "1.5.0"; }
>       { cases = [ "8.12" preds.true  ]; out = "1.4.0"; }
> ```
> 
> E.g. it's not very obvious what `["8.13" preds.true]` means.

One thing I always appreciated, coming into the `nix` ecosystem with zero functional programming background, was that I could understand almost all the `nix` code in nixpkgs without much trouble. Thanks @edolstra :heart:
