From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 13 Jun 2021 20:45:45 +0000
Message-ID: <125973.rc650575326@nixpkgs.nixlore.dev>
In-Reply-To: <125973.rc650530857@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.rc650530857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r650575326
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -106,128 +200,45 @@ rec {
> [...]
> +        testName = name;
> +        nodes = nodes pkgs.qemu_test;
> +      };
> +      driverInteractive = mkDriver {
> +        inherit testScript enableOCR skipLint;
> +        testName = name;
> +        nodes = nodes pkgs.qemu;
> +      };

Nice catch! Thx! There was an issue.
