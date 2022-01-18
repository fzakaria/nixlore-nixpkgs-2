From: "CodeLongAndProsper90" <CodeLongAndProsper90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Tue, 18 Jan 2022 23:26:20 +0000
Message-ID: <155541.rc787230609@nixpkgs.nixlore.dev>
In-Reply-To: <155541.rc787225532@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.rc787225532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787230609
X-GitHub-Login: CodeLongAndProsper90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/test-colorizes-hello-world.nix b/pkgs/tools/misc/gay/test-colorizes-hello-world.nix
> @@ -0,0 +1,9 @@
> +{ stdenv, gay }:
> +stdenv.mkDerivation {
> +  name = "gay-test-colors-hello-world";
> +  meta.timeout = 10;
> +  buildCommand = ''
> +  echo Hello World | ${gay}/bin/gay | cat -v | grep -v "Hello World"
> +  touch $out

That's a good point, I chose to err on the side of more tests than not. When I wrote this I was thinking if is colorized, then there will be various ansi escape codes in the middle of the text. I can take it out if you think that's a better option.
