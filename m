From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 14:09:43 +0000
Message-ID: <176464.rc892432541@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891915756@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891915756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892432541
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -101,6 +105,28 @@ python3.pkgs.buildPythonApplication rec {
>      installShellCompletion --bash data/shell-completions/bash/meson
>    '';
>  
> +  # while building documentation meson may want to run binaries for host
> +  # which needs an emulator
> +  # example of an error which this fixes
> +  # [Errno 8] Exec format error: './gdk3-scan'
> +  passthru.crossEmulatorWrapper =

Ok, any suggestions about the name?
