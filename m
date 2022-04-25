From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: init at 5.18.4
Date: Mon, 25 Apr 2022 11:37:05 +0000
Message-ID: <169625.rc857531728@nixpkgs.nixlore.dev>
In-Reply-To: <169625.rc857389007@nixpkgs.nixlore.dev>
References: <169625@nixpkgs.nixlore.dev> <169625.rc857389007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169625#discussion_r857531728
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/devspace/default.nix b/pkgs/development/tools/misc/devspace/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  doCheck = false;

Ah, I see.
I would suggest adding a comment, so the next user isn't confused. 

Also, maybe consider passing a test to nixosTests in am VM, so we know, when something breaks. 
A k8s cluster could maybe be setup there. pgadmin for example tests that way (it expects a working postgres db, https://github.com/NixOS/nixpkgs/blob/2ea2f7b6d0cb7ce0712f2aa80303cda08deb0de2/nixos/tests/pgadmin4.nix).
