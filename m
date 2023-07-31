From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:11:51 +0000
Message-ID: <246251.rc1278643126@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278643126
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = pkgs.fetchgit {
> +    url = "https://github.com/mourednik/argotlunar";
> +    rev = "1527d5dd753a7af32600ac677337469bbf1d40cd";
> +    sha256 = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";
> +  };
> +
> +  buildInputs = [

This needs to be split into `nativeBuildInputs` and `buildInputs`.

The short summary is that `nativeBuildInputs`  are the programs that need to run as part of the build process, whereas `buildInputs` are the actual runtime dependencies of the software you're packing. This matters a lot when cross compiling, where the two might be for different operating systems or different architectures!

Here I think `pkg-config` and `cmake` should be `nativeBuildInputs`.
