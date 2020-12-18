From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtapi: build the 'tapi' executable
Date: Fri, 18 Dec 2020 19:23:55 +0000
Message-ID: <106348.rc546045554@nixpkgs.nixlore.dev>
In-Reply-To: <106348.rc538640492@nixpkgs.nixlore.dev>
References: <106348@nixpkgs.nixlore.dev> <106348.rc538640492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106348#discussion_r546045554
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>    # not allowed for the stdenv.
>    buildInputs = [ ncurses ];
> 
> +  postPatch = ''
> +    patch -p3 < ${./build-tapi-command.patch}

I've opened a upstream PR in https://github.com/tpoechtrager/apple-libtapi/pull/17
