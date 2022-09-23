From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 13:44:37 +0000
Message-ID: <191532.rc978689162@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978678202@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978678202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978689162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  checkInputs = with python.pkgs; [
> +    pytestCheckHook
> +    pytest-django
> +    pytest-factoryboy
> +  ];
> +
> +  # Deactivate debug mode during tests
> +  DEBUG = 0;

Eh yeah, `preCheck` is what I meant. The variable otherwise looks very generic, which worries me.
