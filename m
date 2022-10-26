From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: 1.16.2 -> 1.17.0
Date: Wed, 26 Oct 2022 19:37:37 +0000
Message-ID: <197810.rc1006113455@nixpkgs.nixlore.dev>
In-Reply-To: <197810.patch.30f14e841db7@nixpkgs.nixlore.dev>
References: <197810@nixpkgs.nixlore.dev> <197810.patch.30f14e841db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197810#discussion_r1006113455
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,23 +1,23 @@
> [...]
>    ldflags = [ "-s" "-w" ];
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = temporal-cli;
> -  };
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

```suggestion

  passthru.tests.version = testers.testVersion {
    package = temporal-cli;
    # the app writes a default config file at startup
    command = "HOME=$(mktemp -d) ${meta.mainProgram} --version";
  };

```
