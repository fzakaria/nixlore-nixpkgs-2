From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sun, 13 Jun 2021 04:39:01 +0000
Message-ID: <126640.rc650468174@nixpkgs.nixlore.dev>
In-Reply-To: <126640.patch.b20262a00f47@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.patch.b20262a00f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650468174
X-GitHub-Login: happysalada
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

you don't need propagatedBuildInputs here, buildInputs should suffice.
You can try to check the references to a derivation that you built (a closure) like so
`nix-store --query --references ./result/`
iproute2mac should appear in the final references.
