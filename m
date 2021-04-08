From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 08 Apr 2021 17:36:32 +0000
Message-ID: <116747.rc609940927@nixpkgs.nixlore.dev>
In-Reply-To: <116747.rc607403043@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.rc607403043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r609940927
X-GitHub-Login: jakubgs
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

You're right. Changed.
