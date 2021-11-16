From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Tue, 16 Nov 2021 18:47:14 +0000
Message-ID: <145896.rc750565702@nixpkgs.nixlore.dev>
In-Reply-To: <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r750565702
X-GitHub-Login: SuperSandro2000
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

Did you build this with sandbox enabled? I would expect it to fail as soon as it tries to write something into $HOME?
