From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:14:11 +0000
Message-ID: <188272.rc958465534@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc955011756@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc955011756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958465534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trillian/gomod2nix.toml b/pkgs/tools/misc/trillian/gomod2nix.toml
> @@ -0,0 +1,167 @@
> +schema = 3
> +subPackages = ["cmd/trillian_log_server", "cmd/trillian_log_signer", "cmd/createtree", "cmd/deletetree", "cmd/updatetree"]
> +goPackagePath = "github.com/google/trillian"

> There is no `src` attribute explicitly being set.

I am not really a fan of this. If I want to access the source files nix is building things from to investigate and debug packages I often use ``nix build .#name.src`` and I would tell people to do that when debugging. Could we add it at least as an alias back to make things more uniform with other packages?

Also we need to make sure that it is clear in the documentation that ``goPackagePath`` here has nothing to do with buildGoPackage.

BTW what is your plan for documentation?
