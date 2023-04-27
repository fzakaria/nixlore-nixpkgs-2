From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Thu, 27 Apr 2023 10:49:17 +0000
Message-ID: <227914.rc1178975890@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1178975890
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +lib.makeScope newScope (self: with self; {
> +  callPackage = self.callPackage;
> +
> +  # Pinned from https://github.com/oriansj/stage0-posix/commit/bdd3ee779adb9f4a299059d09e68dfedecfd4226
> +  version = "unstable-2023-04-24";
> +
> +  # We don't have access to utilities such as fetchgit and fetchzip since they
> +  # would introduce a circular dependency. The only tool we have to fetch source

Can you explain what the circular dependency would be on? Is it on `git` and `zip` and their dependencies, which wouid need to be built?
