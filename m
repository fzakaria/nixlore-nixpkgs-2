From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwidtrees: 1.0.2 -> 1.0.3
Date: Sun, 08 Nov 2020 21:18:23 +0000
Message-ID: <103149.rc519478352@nixpkgs.nixlore.dev>
In-Reply-To: <103149.rc519477093@nixpkgs.nixlore.dev>
References: <103149@nixpkgs.nixlore.dev> <103149.rc519477093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103149#discussion_r519478352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwidtrees/default.nix b/pkgs/development/python-modules/urwidtrees/default.nix
> @@ -3,20 +3,21 @@
> [...]
> -    sha256 = "1n1kpidvkdnsqyb82vlvk78gmly96kh8351lqxn2pzgwwns6fml2";
> +    sha256 = "sha256-yGSjwagCd5TiwEFtF6ZhDuVqj4PTa5pVXhs8ebr2O/g=";
>    };
>  
> -  propagatedBuildInputs = [ urwid ];
> +  propagatedBuildInputs = [ urwid mock ];
>  
>    checkInputs = [ glibcLocales ];

it will still be present during the build, and it does in fact build

```
[nix-shell:~/.cache/nixpkgs-review/pr-103149-1]$ nix-build ./nixpkgs/ -A python3Packages.urwidtrees
/nix/store/dmgiwb6jkd7y7hr7k034xa0l7ciccr63-python3.8-urwidtrees-1.0.3

[nix-shell:~/.cache/nixpkgs-review/pr-103149-1]$ cd nixpkgs/
COPYING  default.nix  doc  flake.nix  lib  maintainers  nixos  pkgs  README.md

[nix-shell:~/.cache/nixpkgs-review/pr-103149-1/nixpkgs]$ git diff
diff --git a/pkgs/development/python-modules/urwidtrees/default.nix b/pkgs/development/python-modules/urwidtrees/default.nix
index 442b4ce3ad8..737f63a6801 100644
--- a/pkgs/development/python-modules/urwidtrees/default.nix
+++ b/pkgs/development/python-modules/urwidtrees/default.nix
@@ -17,9 +17,9 @@ buildPythonPackage rec {
     sha256 = "sha256-yGSjwagCd5TiwEFtF6ZhDuVqj4PTa5pVXhs8ebr2O/g=";
   };

-  propagatedBuildInputs = [ urwid mock ];
+  propagatedBuildInputs = [ urwid ];

-  checkInputs = [ glibcLocales ];
+  checkInputs = [ glibcLocales mock ];
   LC_ALL="en_US.UTF-8";

   meta = with stdenv.lib; {
```
