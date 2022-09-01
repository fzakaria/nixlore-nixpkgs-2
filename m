From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Thu, 01 Sep 2022 11:39:10 +0000
Message-ID: <189186.rc960545535@nixpkgs.nixlore.dev>
In-Reply-To: <189186.rc960510318@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev> <189186.rc960510318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#discussion_r960545535
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "sha256-bepv8Ns8vcpLpmO7fsRgGijB9B6kQ5HhxUhIuEpGtOY=";
> +
> +  ldflags = [ "-X 'github.com/cloudposse/atmos/cmd.Version=${version}'" ];
> +
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''

I do it via `installCheckPhase` much more often and there's been a lot of discussions around the positives and negatives (I can't find any links ATM)

It's not really standardized, just completely random

```
λ rg "version \| " --files-with-matches | grep ".nix" | grep -v "/tests/" | wc -l
73
λ rg "testers\.testVersion \{" --files-with-matches | wc -l
131
```

my main reasons for not doing the passthru is 1: I need to remember to build `xyz.passthru.tests.version`, 2: I don't like having to import the package into itself to provide it to the test passthru because it's hideous
