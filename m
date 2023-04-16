From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 22:59:32 +0000
Message-ID: <201027.rc1168046973@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1168009461@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1168009461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1168046973
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/list-dart-deps/default.nix b/pkgs/build-support/dart/list-dart-deps/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, dart
> +, jq
> +}:
> +deps:
> +
> +builtins.fromJSON (builtins.readFile (stdenv.mkDerivation {

It is used [here](https://github.com/NixOS/nixpkgs/blob/0495725a1f8e9df1ac3996459a9bb82305e69242/pkgs/build-support/flutter/default.nix#L112).

It is IFD, but it will generally only be evaluated right before a package build so I think it's all right. There's no easy way to do this without IFD.
