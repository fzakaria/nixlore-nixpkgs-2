From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 21:03:49 +0000
Message-ID: <176464.rc892865861@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891915756@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891915756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892865861
X-GitHub-Login: Mindavi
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

Sounds reasonable to me to put it in setup-hooks.
