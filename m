From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Tue, 16 Nov 2021 19:17:49 +0000
Message-ID: <145896.rc750587657@nixpkgs.nixlore.dev>
In-Reply-To: <145896.rc750565702@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.rc750565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r750587657
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # Archive does not have a subdirectory
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  # Use shipped Qt5 libs
> +  runtimeDependencies = [ "$out" ];
> +
> +  postUnpack = ''
> +    perl ${extract}/extract.pl -s Home=/ 010EditorLinux64Installer

Yes (sandbox is on by default).

It doesn't actually write to `$HOME` - it writes to _install_dir_. If `Home` is not set to `/` it creates a pointless directory structure (`./install_dir/home/$USER/010editor`) instead of `./install_dir/010editor`. Other than that, it's not used.

Note that the script also supports `--prefix`, but that effectively renames `install_dir` - neither variables are in any way used to modify the installer payload.
