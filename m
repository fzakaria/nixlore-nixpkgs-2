From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sun, 14 Jan 2024 09:53:52 +0000
Message-ID: <234367.rc1451696940@nixpkgs.nixlore.dev>
In-Reply-To: <234367.rc1451601909@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.rc1451601909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451696940
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +      (builtins.filter builtins.pathExists)
> +    ];
> +    infoPaths = docPaths "info";
> +    manPaths = docPaths "man";
> +
> +    # some packages neglect to build an info dir file
> +    infoDirAddenda = stdenv.mkDerivation {
> +      inherit (stdenv) system;

There are packages in Nixpkgs that carry "info" docs but where the derivation does not build the "directory" file, so those docs remain hidden.  I suppose a better (or parallel) thing to do would be to open issues against such packages, but this workaround is easy enough.
