From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 04:50:55 +0000
Message-ID: <176464.rc891915756@nixpkgs.nixlore.dev>
In-Reply-To: <176464@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891915756
X-GitHub-Login: Ericson2314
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

I don't really like mashing things in `passthru`. How do you all feel about putting this in `pkgs/build-support/setup-hooks`?
