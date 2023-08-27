From: "simonrw" <simonrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Sun, 27 Aug 2023 19:51:35 +0000
Message-ID: <231366.rc1306713666@nixpkgs.nixlore.dev>
In-Reply-To: <231366.rc1299152739@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.rc1299152739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1306713666
X-GitHub-Login: simonrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    x86_64-darwin = {
> +      filename = "packager-osx-x64";
> +      hash = "sha256-fFBtOp/Zb37LP7TWAEB0yp0xM88cMT9QS59EwW4MrAY=";
> +    };
> +  }."${stdenv.hostPlatform.system}"
> +    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +in
> +stdenv.mkDerivation rec {

Thanks, I only learnt about the `finalAttrs` pattern recently. I didn't realise it was recommended practice, but I'm glad it is!
