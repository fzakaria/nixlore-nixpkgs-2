From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyndnsc: init at 0.5.1
Date: Wed, 02 Dec 2020 19:45:53 +0000
Message-ID: <105715.rc534436366@nixpkgs.nixlore.dev>
In-Reply-To: <105715.patch.b0d6df575c32@nixpkgs.nixlore.dev>
References: <105715@nixpkgs.nixlore.dev> <105715.patch.b0d6df575c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105715#discussion_r534436366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dyndns/dyndnsc/default.nix b/pkgs/applications/networking/dyndns/dyndnsc/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      #
> +      # The tests that spawn a server using Bottle cannot be run on
> +      # macOS or Windows as the default multiprocessing start method
> +      # on those platforms is 'spawn', which requires the code to be
> +      # run to be picklable, which this code isn't.
> +      # Additionaly, other start methods are unsafe and prone to failure
> +      # on macOS; see https://bugs.python.org/issue33725.
> +      testsToDisable = [ "dnswanip" ]

This could then be replaced with disabledTest = [ "test..." ];
