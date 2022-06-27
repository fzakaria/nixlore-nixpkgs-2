From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-tools.buildImage contents attribute is assumed to be a string
Date: Mon, 27 Jun 2022 20:05:44 +0000
Message-ID: <179371.c1167828253@nixpkgs.nixlore.dev>
In-Reply-To: <179371@nixpkgs.nixlore.dev>
References: <179371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179371#issuecomment-1167828253
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem to me that they are "assumed" to be strings, but that they are converted to strings. Are you aware that a derivation is coerced to a string of its store path when interpolated into string?
```
$ nix repl
Welcome to Nix 2.8.1. Type :? for help.

nix-repl> :l <nixpkgs>
Added 16471 variables.

nix-repl> pkgs.hello
«derivation /nix/store/c5z17mzh3rawxypqs8jd2xcazhysrinh-hello-2.12.drv»

nix-repl> "${pkgs.hello}"
"/nix/store/4fy9jnx6s5n0j9yyg38ldv2z8i9cmrix-hello-2.12"
```
