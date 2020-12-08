From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtapi: build the 'tapi' executable
Date: Tue, 08 Dec 2020 17:33:55 +0000
Message-ID: <106348.rc538640492@nixpkgs.nixlore.dev>
In-Reply-To: <106348.patch.5c352131b481@nixpkgs.nixlore.dev>
References: <106348@nixpkgs.nixlore.dev> <106348.patch.5c352131b481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106348#discussion_r538640492
X-GitHub-Login: matthewbauer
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

Could you open a PR at https://github.com/tpoechtrager/apple-libtapi with this change? This should help make sure this stays up to date.
