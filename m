From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pathvector: init at 5.11.1
Date: Mon, 18 Apr 2022 15:57:52 +0000
Message-ID: <168992.rc852218877@nixpkgs.nixlore.dev>
In-Reply-To: <168992.rc851702364@nixpkgs.nixlore.dev>
References: <168992@nixpkgs.nixlore.dev> <168992.rc851702364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168992#discussion_r852218877
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pathvector/default.nix b/pkgs/tools/networking/pathvector/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  excludedPackages = [ "tests" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [ "-X main.version=${version}" "-X main.commit=${src.rev}" "-X main.date=unknown" ];
> +
> +  checkPhase = ''
> +    runHook preCheck

I switched to using `doCheck = false` to disable the tests.  It seems that most of the tests rely on external services and there is no way to easily disable them without either patching or PRing upstream a way to skip those "external integration" tests.

If you rather I take a different approach to this, please let me know.
