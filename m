From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 01 Nov 2020 13:13:41 +0000
Message-ID: <102235.rc515620877@nixpkgs.nixlore.dev>
In-Reply-To: <102235.rc515534464@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.rc515534464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515620877
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4302,7 +4306,10 @@ in {
>  
>    paperspace = callPackage ../development/python-modules/paperspace { };
>  
> +  openpaperwork-core = callPackage ../applications/office/paperwork/opencore.nix { };
> +  openpaperwork-gtk = callPackage ../applications/office/paperwork/opengtk.nix { };

Okay, where do I find the latter and what's the difference between them?

**Edit:**
```sh-session
$ git grep -i '\<paperwork.gtk'
pkgs/applications/office/paperwork/default.nix:  sourceRoot = "source/paperwork-gtk";
pkgs/applications/office/paperwork/default.nix:    cat - ../AUTHORS.py > src/paperwork_gtk/_version.py <<EOF
pkgs/applications/office/paperwork/default.nix:    XDG_DATA_HOME=$out/share $out/bin/paperwork-gtk install --user
pkgs/applications/office/paperwork/default.nix:      $out/bin/paperwork-gtk chkdeps
$ ls pkgs/applications/office/paperwork
backend.nix  default.nix  opencore.nix  opengtk.nix  shell.nix  src.nix
```
