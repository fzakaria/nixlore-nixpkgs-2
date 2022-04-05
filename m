From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Tue, 05 Apr 2022 13:03:19 +0000
Message-ID: <166909.rc842759626@nixpkgs.nixlore.dev>
In-Reply-To: <166909.patch.55a070a61664@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.patch.55a070a61664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r842759626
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

We want interactive most likely.
