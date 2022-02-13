From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Sun, 13 Feb 2022 19:52:58 +0000
Message-ID: <159875.rc805406863@nixpkgs.nixlore.dev>
In-Reply-To: <159875.patch.2137cc73fac9@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev> <159875.patch.2137cc73fac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#discussion_r805406863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,19 +1,29 @@
> [...]
> +, pipewire
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "lv2";
>    version = "1.18.2";
>  
> +  outputs = [ "out" "dev" ];

Yeah, looks like mostly tooling. Probably also need `outputBin = "dev";`.
