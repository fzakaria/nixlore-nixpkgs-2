From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Tue, 06 Apr 2021 00:05:47 +0000
Message-ID: <116747.rc607403043@nixpkgs.nixlore.dev>
In-Reply-To: <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r607403043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  subPackages = [ "bind" "cmd/gobind" "cmd/gomobile" ];
> +
> +  # go: cannot find GOROOT directory: go
> +  doCheck = false;
> +
> +  patches = [ ./resolve-nix-android-sdk.patch ];
> +
> +  buildInputs = [ makeWrapper ] ++ lib.optional stdenv.isDarwin xcodeWrapper;

That should be most likely nativeBuildInputs.
