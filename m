From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 21:54:54 +0000
Message-ID: <119922.rc618762858@nixpkgs.nixlore.dev>
In-Reply-To: <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618762858
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -499,17 +523,29 @@ let
> [...]
> +
> +    installPhase = "includesPhase";
> +    dontBuild = true;
> +    noCC = true;
> +  };
> +
> +  # The full kernel
> +  sys = netbsd.sys-headers.override {

It's a bit unintuitive that the kernel overrides its headers and not the other way around.  I think you mentioned on IRC there's a reason it has to be this way -- what is it?
