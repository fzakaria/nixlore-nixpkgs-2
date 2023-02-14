From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 15:01:40 +0000
Message-ID: <216245.rc1105942852@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1105932253@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1105932253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105942852
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +} @ args:
> +let
> +  data = import ./sources.nix args;
> +
> +  pythonInUse = python3.withPackages (p: [ p.face_recognition (p.opencv4.override { enableGtk3 = true; }) ]);
> +
> +  useEditor = writeShellScript "howdy-use-editor" ''
> +    [ $EDITOR ] && $EDITOR $@ || "EDITOR environment variable is not set, cannot continue"

Oh right, I forgot that.
