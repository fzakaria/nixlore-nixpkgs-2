From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Wed, 14 Apr 2021 09:18:35 +0000
Message-ID: <118685.rc613081482@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc612031635@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc612031635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r613081482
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

So it turns out the hash of the vendor dependencies changes on this commit (rust 1.51 update) 6f73a8570ca0cb6d567e8eaebc59293f12bb7483

If I rebase my commits on top of that I get the hash that you suggest. If I rebase on top of the commit just before that I get my original hash. This is very strange as I didn't see any other packages having this issue. I updated this PR and I'll try to figure out what's going on separately
