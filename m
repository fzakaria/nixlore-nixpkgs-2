From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pillow: Add libxcb support, convert to generic; pythonPackages.pillow-simd: Init at 7.0.0.post3
Date: Fri, 01 Jan 2021 04:59:32 +0000
Message-ID: <108098.rc550731458@nixpkgs.nixlore.dev>
In-Reply-To: <108098.patch.63e1b20c1623@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev> <108098.patch.63e1b20c1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098#discussion_r550731458
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-simd/default.nix b/pkgs/development/python-modules/pillow-simd/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "Pillow-SIMD";
> +  version = "7.0.0.post3";
> +
> +  src = fetchFromGitHub {
> +    owner = "uploadcare";
> +    repo = "pillow-simd";
> +    # there are no upstream tags. Grab the commit when the version in src/PIL/_version.py is bumped
> +    rev = "485d2fe0779a6b0fbda7d149e2ee2a3e6bf168f3";

I can see tags for e.g. v7.0.0.post3.

Also, as a general rule, you probably want the commit *immediately before* the version is bumped, because in my experience usually the version bump happens at the beginning of the dev cycle.
