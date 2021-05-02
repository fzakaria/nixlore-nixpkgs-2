From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sun, 02 May 2021 17:36:07 +0000
Message-ID: <119638.rc624729256@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.1ee008fcb5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r624729256
X-GitHub-Login: Ma27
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

I still think that these `foo = foo` expressions are kinda weird. Instead you'd generally use `inherit foo`.
