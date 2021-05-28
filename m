From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Fri, 28 May 2021 21:38:38 +0000
Message-ID: <124055.rc641826627@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467116@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641826627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "plausible";
> +    repo = "analytics";
> +    rev = "v${version}";
> +    sha256 = "03lm1f29gwwixnhgjish5bhi3m73qyp71ns2sczdnwnbhrw61zps";
> +  };
> +
> +  mixDeps = beamPackages.fetchMixDeps {

With `mixNIxDeps` generated & set I get the following compilation error:

```
plausible> == Compilation error in file lib/plausible/clickhouse_repo.ex ==
plausible> ** (ArgumentError) adapter ClickhouseEcto was not compiled, ensure it is correct and it is included as a project dependency
plausible>     (ecto 3.6.1) lib/ecto/repo/supervisor.ex:60: Ecto.Repo.Supervisor.compile_config/2
plausible>     lib/plausible/clickhouse_repo.ex:2: (module)
plausible>     (stdlib 3.14.2) erl_eval.erl:680: :erl_eval.do_apply/6
error: build of '/nix/store/283178iklq7nsbr9dqr443a0lklsjs4h-plausible-1.3.0.drv' on 'ssh-ng://builder-ng' failed: error: builder for '/nix/store/283178iklq7nsbr9dqr443a0lklsjs4h-plausible-1.3.0.drv' failed with exit code 1
error: builder for '/nix/store/283178iklq7nsbr9dqr443a0lklsjs4h-plausible-1.3.0.drv' failed with exit code 1

```

An idea what's going on here?
