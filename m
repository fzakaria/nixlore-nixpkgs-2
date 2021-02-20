From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: add password list to output
Date: Sat, 20 Feb 2021 23:00:00 +0000
Message-ID: <113798.rc579720580@nixpkgs.nixlore.dev>
In-Reply-To: <113798.rc579715394@nixpkgs.nixlore.dev>
References: <113798@nixpkgs.nixlore.dev> <113798.rc579715394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113798#discussion_r579720580
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mysqltuner/default.nix b/pkgs/tools/misc/mysqltuner/default.nix
> @@ -14,14 +14,19 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    install -m0755 mysqltuner.pl $out/bin/mysqltuner
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    install -Dm 0755 mysqltuner.pl "$out/bin/mysqltuner"
> +    install -Dm 0644 basic_passwords.txt "$out/bin/basic_passwords.txt"

This patch could do the trick
```patch
diff --color -ur a/mysqltuner.pl b/mysqltuner.pl
--- a/mysqltuner.pl	2021-02-20 23:56:40.274073201 +0100
+++ b/mysqltuner.pl	2021-02-20 23:58:47.700680798 +0100
@@ -163,7 +163,7 @@
 my $devnull = File::Spec->devnull();
 my $basic_password_files =
   ( $opt{passwordfile} eq "0" )
-  ? abs_path( dirname(__FILE__) ) . "/basic_passwords.txt"
+  ? abs_path( dirname(__FILE__) ) . "/../share/basic_passwords.txt"
   : abs_path( $opt{passwordfile} );
 
 # Username from envvar
```
