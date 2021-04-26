From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgit-fish: init 0.0.0
Date: Mon, 26 Apr 2021 11:55:35 +0000
Message-ID: <120673.rc620226179@nixpkgs.nixlore.dev>
In-Reply-To: <120673.rc620205351@nixpkgs.nixlore.dev>
References: <120673@nixpkgs.nixlore.dev> <120673.rc620205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120673#discussion_r620226179
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildFishPlugin, fetchFromGitHub, git, fzf }:
> +
> +buildFishPlugin rec {
> +  pname = "forgit";
> +  version = "unstable-2021-04-09";
> +
> +  buildInputs = [ git fzf ];

> But aren't nativeBuildInputs the build dependencies?
> Also, I just checked the code, it always refers to them without the full path, so if they're the path it should work.

To clarify: since there's no linking step in `buildFishPlugin`, and since `buildInputs` doesn't alter the user's `PATH`, the dependencies to the nix store paths are lost for runtime.
