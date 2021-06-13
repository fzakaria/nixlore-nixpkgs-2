From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sun, 13 Jun 2021 04:47:51 +0000
Message-ID: <126640.rc650468852@nixpkgs.nixlore.dev>
In-Reply-To: <126640.rc650468174@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.rc650468174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650468852
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hyprspace/default.nix b/pkgs/applications/networking/hyprspace/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +assert stdenv.isDarwin -> iproute2mac != null;
> +
> +buildGoModule rec {
> +  pname = "hyprspace";
> +  version = "0.1.2";
> +
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin iproute2mac;

Would `iproute2mac` appear in $PATH with buildInputs (though i'm not sure if propagatedBuildInputs does that either)? From what i read in the README of hyprspace, it's needed at runtime. Alternatively we could create a wrapper script that puts iproute2mac in the $PATH.
