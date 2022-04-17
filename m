From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pathvector: init at 5.11.1
Date: Sun, 17 Apr 2022 04:49:36 +0000
Message-ID: <168992.rc851702364@nixpkgs.nixlore.dev>
In-Reply-To: <168992.patch.056fd0af5e40@nixpkgs.nixlore.dev>
References: <168992@nixpkgs.nixlore.dev> <168992.patch.056fd0af5e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168992#discussion_r851702364
X-GitHub-Login: SuperSandro2000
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

What is this? If there are tests we want to run them and if the package has none nothing shoud break.
