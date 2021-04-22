From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:08:02 +0000
Message-ID: <119922.rc618768884@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618762858@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618762858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618768884
X-GitHub-Login: Ericson2314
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

overriding the later thing in the bootstrap to provide the earlier thing will cause infinitely recursion.
