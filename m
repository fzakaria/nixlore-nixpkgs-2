From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Mon, 11 Apr 2022 09:09:44 +0000
Message-ID: <166909.rc847108545@nixpkgs.nixlore.dev>
In-Reply-To: <166909.rc842759626@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.rc842759626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r847108545
X-GitHub-Login: fedeinthemix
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

I see thanks for the explanation. The shell in that script doesn't have any interaction with the user. It's just used to launch a server. What's the benefit of using `bashInteractive` in this case?
