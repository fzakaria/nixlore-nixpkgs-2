From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Wed, 14 Apr 2021 08:13:21 +0000
Message-ID: <118685.rc613033420@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc612031635@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc612031635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r613033420
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MaterializeInc";
> +    repo = pname;
> +    inherit rev;
> +    hash = "sha256-8nonB/KRv4qOGvJhh0v3UwlBzAXfzb3afeCm/7/E0AU=";
> +  };
> +
> +  cargoSha256 = "sha256-6bObwtUGTLG8oCNzRnW31gFhb4yBwqDkoijkivPY1z0=";

This looks fine except for the warning which heavily hints to an issue with your build setup.

At this point it really looks like an issue with your build machine. Why is that file writable? Can you try running the build on a machine with a clean nix state?

I have run this build from a clean state on 3 different machines and it works fine. I'm going to also run the nix-review tool on this to quadruple check
