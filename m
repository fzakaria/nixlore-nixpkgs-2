From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 19:35:11 +0000
Message-ID: <153275.rc882043320@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.31da251850a8@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.31da251850a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r882043320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix b/pkgs/development/libraries/gdk-pixbuf/multiple-module-files-test/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +runCommand "pixbuf-mmf-test" {} ''
> +  mkdir -p $out
> +  set +e
> +
> +  function test {
> +    modulepath=$1
> +    testfile=$2
> +    GDK_PIXBUF_MODULE_FILE=$modulepath ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer $testfile $out/$(basename $testfile) > /dev/null

The arguments should be quoted – try copying the script into a separate file and running `shellcheck` on it.
