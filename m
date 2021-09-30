From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Thu, 30 Sep 2021 16:34:37 +0000
Message-ID: <119638.rc719578138@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc624729256@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc624729256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r719578138
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  name = "nc-app-${name}";
> +  version = "${version}";
> +
> +  src = pkgs.fetchurl {
> +    url = url;
> +    sha256 = sha256;

Yep, we prefer to use `inherit`.
