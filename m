From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 14:34:03 +0000
Message-ID: <180192.rc913871783@nixpkgs.nixlore.dev>
In-Reply-To: <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev> <180192.patch.70b5ad5eca9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#discussion_r913871783
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "hyprpaper";
> +  version = "unstable-2022-07-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprwm";
> +    repo = pname;
> +    rev = "e15912e9817d79bb988085c88e313fac5ab60940";
> +    leaveDotGit = true;

This is non-deterministic. Apparently. Sometimes. 

If there's a simple `substituteInPlace` you could add to hardcode the `version` to the Nix one that'd be nice.
