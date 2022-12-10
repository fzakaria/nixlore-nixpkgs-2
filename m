From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Sat, 10 Dec 2022 21:24:19 +0000
Message-ID: <205376.rc1045138264@nixpkgs.nixlore.dev>
In-Reply-To: <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1045138264
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  configureFlags = [ "--sysconfdir=/etc" ];
> +
> +  LDFLAGS = lib.optionalString static "-static-libgcc -static";
> +
> +  meta = with lib; {
> +    description = "A set of functions making it easier to write hamradio programs";

The summary from `libax25.specfile.in` is "AX.25 library for hamradio applications" - should we make this match?
