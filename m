From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 19:30:18 +0000
Message-ID: <153275.rc882039486@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.31da251850a8@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.31da251850a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r882039486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix
> @@ -0,0 +1,34 @@
> +# Simple tests for multiple module files functionality.
> +# In the future, would like to test precedence, more than two files, unexpected inputs/fuzzing.
> +{ runCommand, gdk-pixbuf, librsvg}:
> +runCommand "pixbuf-mmf-test" {} ''
> +  mkdir -p $out
> +  set +e
> +
> +  function test {

`test` is a POSIX thing so we probably should not shadow it.
