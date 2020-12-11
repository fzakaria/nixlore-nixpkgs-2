From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: init at 0.5.0
Date: Fri, 11 Dec 2020 22:57:44 +0000
Message-ID: <106483.rc541385291@nixpkgs.nixlore.dev>
In-Reply-To: <106483.rc541240919@nixpkgs.nixlore.dev>
References: <106483@nixpkgs.nixlore.dev> <106483.rc541240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106483#discussion_r541385291
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;
> +
> +  subPackages = [ "cmd/flux" ];
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];

Thanks for reviewing! 
Both options are necessary, to know more about the go toolchain, you can take a look here: https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules. It explains the `subPackages` option.

The `buildFlagsArray` values are taken from upstream: 

https://github.com/fluxcd/flux2/blob/0ba6fc1b366bd6f2ce231d3ac8a95eac57ff8554/.goreleaser.yml#L6

The `-X main.VERSION` is needed because without it, the `flux --version` command will return version 0

Those two flags are pretty common between the go derivations
