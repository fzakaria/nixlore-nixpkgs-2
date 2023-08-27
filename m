From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Sun, 27 Aug 2023 20:24:55 +0000
Message-ID: <231366.rc1306718339@nixpkgs.nixlore.dev>
In-Reply-To: <231366.rc1299152739@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.rc1299152739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1306718339
X-GitHub-Login: AndersonTorres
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

It is not recommended yet because this pattern was not ported outside `mkDerivation`.
