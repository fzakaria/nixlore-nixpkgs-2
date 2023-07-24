From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Mon, 24 Jul 2023 12:13:08 +0000
Message-ID: <245170.rc1272179959@nixpkgs.nixlore.dev>
In-Reply-To: <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev> <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#discussion_r1272179959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +  offlineCache = stdenv.mkDerivation {
> +    name = "hedgedoc-${version}-offline-cache";
> +    inherit src;
> +
> +    nativeBuildInputs = [
> +      cacert # needed for git
> +      gitMinimal # needed for a dep
> +      nodePackages.npm # needed for a dep

This is also in nodejs directly but if it works, it works
