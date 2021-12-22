From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 22 Dec 2021 09:35:47 +0000
Message-ID: <124378.rc773740710@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc730913143@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc730913143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r773740710
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,70 @@
> [...]
> +  vendorSha256 = null;
> +
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
> +
> +  inherit nativeBuildInputs buildInputs;
> +
> +  postPatch = ''
> +    patchShebangs .

Ah, probably by finding all paths that need patching. Not sure why this is better. It will break quicker, but maybe take a little less build time.
