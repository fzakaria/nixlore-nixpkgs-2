From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croodle: init at 0.6.2
Date: Mon, 10 Jul 2023 08:57:43 +0000
Message-ID: <242287.rc1257940922@nixpkgs.nixlore.dev>
In-Reply-To: <242287.patch.8dcb741e56c0@nixpkgs.nixlore.dev>
References: <242287@nixpkgs.nixlore.dev> <242287.patch.8dcb741e56c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242287#discussion_r1257940922
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/croodle/default.nix b/pkgs/servers/web-apps/croodle/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "croodle";
> +  version = "0.6.2";
> +
> +  src = builtins.fetchurl {
> +    url = "https://github.com/jelhan/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";

Don't use `pname` in the `url`. Changing/overriding the `pname` attribute should not alter the source URL. See https://github.com/nix-community/nixpkgs-lint/issues/21
