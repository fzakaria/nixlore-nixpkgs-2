From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Tue, 13 Apr 2021 14:29:55 +0000
Message-ID: <118685.rc612501037@nixpkgs.nixlore.dev>
In-Reply-To: <118685.rc612031635@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.rc612031635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r612501037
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

This is very strange, I can't reproduce that. Here is what I've tested:

* Building on Linux on the current commit after setting hash = lib.fakeSha256 to force recalculation
* Same as above after rebasing on top of current master
* Building on OSX with completely clean state

Can you provide the steps you're using to build? I'm testing with `nix-build -A materialize` inside my nixpkgs checkout

I also don't see that suspicious file warning on my machine in case it gives you any hints
