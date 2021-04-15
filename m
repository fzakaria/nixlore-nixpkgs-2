From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 15 Apr 2021 17:56:48 +0000
Message-ID: <104457.rc614280179@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc613925643@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc613925643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r614280179
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -59,7 +70,12 @@ buildPerlPackage rec {
> [...]
>    postInstall = ''
>      for prog in $out/bin/*; do
> -        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [ git ]}
> +        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [
> +          git
> +          /* for InlineC */
> +          gnumake
> +          stdenv.cc

Well, according to [public-inbox-tuning](https://public-inbox.org/public-inbox-tuning.html), recent `public-inbox` generates and compiles C code at runtime to increase performance:
```
  Process spawning
    Our optional use of Inline::C speeds up subprocess spawning from large
    daemon processes.

    To enable Inline::C, either set the "PERL_INLINE_DIRECTORY" environment
    variable to point to a writable directory, or create
    "~/.cache/public-inbox/inline-c" for any user(s) running public-inbox
    processes.

    More (optional) Inline::C use will be introduced in the future to lower
    memory use and improve scalability.
```
I've little experience with cross-compiling using Nixpkgs, so I don't know when or how it will break, nor how to address that concern. Should I use something else than `stdenv.cc` to get the target's compiler? Should I put `InlineC` usage behind a package option?
