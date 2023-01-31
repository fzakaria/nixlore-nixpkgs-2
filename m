From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 02:27:57 +0000
Message-ID: <213399.rc1091363540@nixpkgs.nixlore.dev>
In-Reply-To: <213399.rc1091344361@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.rc1091344361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091363540
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildGoModule
> +, clangStdenv
> +, pkg-config
> +, alsa-lib
> +, flac
> +}:
> +
> +buildGoModule.override { stdenv = clangStdenv; } rec {

That's it: https://github.com/NixOS/nixpkgs/blob/2bf344a7a2e27912051e6b1c419f1712b6e60f3f/pkgs/development/compilers/gcc/12/default.nix#L4
Our gcc only has objc support on darwin.
