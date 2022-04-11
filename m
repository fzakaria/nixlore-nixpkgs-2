From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Mon, 11 Apr 2022 09:01:51 +0000
Message-ID: <166909.rc847101552@nixpkgs.nixlore.dev>
In-Reply-To: <166909.rc842759626@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.rc842759626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r847101552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/notebook.nix b/pkgs/applications/science/math/wolfram-engine/notebook.nix
> @@ -0,0 +1,9 @@
> +{ lib, stdenv, writeScriptBin, jupyter, wolfram-for-jupyter-kernel }:
> +
> +let
> +  wolfram-jupyter = jupyter.override { definitions = { wolfram = wolfram-for-jupyter-kernel.definition; }; };
> +in
> +  writeScriptBin "wolfram-notebook" ''
> +    #! ${stdenv.shell}

No, bashInteractive is a bash build with readline support, nothing else.
