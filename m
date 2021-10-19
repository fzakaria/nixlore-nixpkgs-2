From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:26:56 +0000
Message-ID: <124556.rc731927032@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731920893@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731920893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731927032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -774,7 +774,7 @@ The standard environment provides a number of useful functions.
> 
>  ### `makeWrapper` \<executable\> \<wrapperfile\> \<args\> {#fun-makeWrapper}
> 
> -Constructs a wrapper for a program with various possible arguments. For example:
> +A setup-hook that can be added to a derivation's inputs. It adds a `makeWrapper` bash function that constructs a wrapper for a program with various possible arguments. For example:

But it's not available as a command unless you add it to `nativeBuildInputs`. It's not trivial IMO that inside a section named "functions that stdenv provides" you will encounter a function that's _not_ available unless you add something to `nativeBuildInputs`, so I wanted to emphasize that.
