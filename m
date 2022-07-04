From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 04 Jul 2022 23:57:53 +0000
Message-ID: <179963.rc913299330@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.54b477a0f606@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.54b477a0f606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r913299330
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/test.nix b/pkgs/development/tools/java/jprofiler/test.nix
> @@ -0,0 +1,8 @@
> +{ runCommand, jprofiler }:
> +
> +runCommand "jprofiler-test-run" {
> +  nativeBuildInputs = [ jprofiler ];
> +} ''
> +  diff -U3 --color=auto <((jpcontroller -n -f /dev/null 2>&1 || true) | head -n 1 ) <(echo 'No profiled JVMs found.')
> +  touch $out

IMO this is a useless test because it doesn't test functionality, just the fact that the executable could be... executed. Also, why not test all of the executables in `/bin` then?
