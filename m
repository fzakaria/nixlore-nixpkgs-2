From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 19:26:40 +0000
Message-ID: <172808.rc872716118@nixpkgs.nixlore.dev>
In-Reply-To: <172808.rc872380933@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev> <172808.rc872380933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808#discussion_r872716118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp ./semgrep-files/semgrep-core $out/bin
> +  '';
> +
> +in buildPythonPackage rec {
> +  pname = "semgrep";
> +  inherit version;
> +
> +  # FIXME: This is also cheating, should fetch from github.

> That involves compiling ocaml. Will take indefinite amount of time.

We have ocaml already in nixpkgs with quite some packages and versions of the compiler. If upstream has genenric build scripts it should ™️ be quite easy to compile it.

> we have a lot of packages that build from pypi

Those are mostly using dist tarballs without any compiled source.
