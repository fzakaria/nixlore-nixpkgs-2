From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qemu: init at 0.6.1.0a1
Date: Mon, 09 May 2022 06:24:30 +0000
Message-ID: <171977.rc867666237@nixpkgs.nixlore.dev>
In-Reply-To: <171977.patch.1d94c47d699a@nixpkgs.nixlore.dev>
References: <171977@nixpkgs.nixlore.dev> <171977.patch.1d94c47d699a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171977#discussion_r867666237
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildPythonPackage
> +, fetchurl
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "qemu";
> +  qemuVersion = "7.0.0";

Looks like that if we don't initiate from `qemu` then it requires manual intervention to keep it in sync. 

Have you thought about add the building of the bindings as part of the `[qemu](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/qemu/default.nix)` package?
