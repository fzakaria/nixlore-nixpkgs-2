From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Tue, 28 Jun 2022 07:47:04 +0000
Message-ID: <179335.rc908151072@nixpkgs.nixlore.dev>
In-Reply-To: <179335.rc908086967@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.rc908086967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r908151072
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, callPackage
> +, semgrep-core
> +, buildPythonApplication
> +, pythonPackages
> +}:
> +
> +let
> +  common = callPackage ./common.nix { };

You dont need to override common. Everything can be overriden in the package as normal with overrideAttrs (probably some nuance with python)
