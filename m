From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 02:29:43 +0000
Message-ID: <213399.rc1091364310@nixpkgs.nixlore.dev>
In-Reply-To: <213399.rc1091344361@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.rc1091344361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091364310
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

Please add a comment about this situation above the override. Let's see if we can add objc support by default to gcc later. cc @trofi as you seem to be familiar with that sort of things.
