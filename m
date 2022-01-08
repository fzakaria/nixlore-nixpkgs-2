From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 11:47:20 +0000
Message-ID: <153987.rc780661409@nixpkgs.nixlore.dev>
In-Reply-To: <153987.r847148087@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.r847148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780661409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix
> @@ -0,0 +1,75 @@
> [...]
> +          example = ["-G1"];
> +          description = "Additional flags to pass to MTR.";
> +        };
> +
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.mtr-exporter;
> +          description = "Overridable MTR exporter package.";

this is a little unclear. what does the override do? maybe:
```suggestion
          description = "Which MTR exporter package to use.";
```
same below.
