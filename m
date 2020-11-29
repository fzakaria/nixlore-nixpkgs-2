From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pupnp: Open enableReuseAddr configure option
Date: Sun, 29 Nov 2020 02:58:32 +0000
Message-ID: <93099.rc532137876@nixpkgs.nixlore.dev>
In-Reply-To: <93099.patch.8326dc9cff10@nixpkgs.nixlore.dev>
References: <93099@nixpkgs.nixlore.dev> <93099.patch.8326dc9cff10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93099#discussion_r532137876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
> @@ -14,6 +16,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>  
> +  configureFlags = lib.optionals enableReuseAddr "--enable-reuseaddr";

We can enable this by default if it does not require any additional inputs.
