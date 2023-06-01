From: "8-bit-fox" <8-bit-fox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 15:17:49 +0000
Message-ID: <234428.rc1213318105@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1213289252@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1213289252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1213318105
X-GitHub-Login: 8-bit-fox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40728,4 +40728,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  please-cli = callPackage ../applications/misc/please-cli { };

I basically went down [that](https://nixos.org/manual/nixpkgs/stable/#sec-hierarchy) flow-chart and ended up in `applications/misc`. The program is interactive: You give it a prompt, it returns a shell command and asks if it should run it.
As such, it would also fit into `tools/system`, but tools states `non-interactivity` for this category.
