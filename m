From: "ianliu" <ianliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Mon, 11 Sep 2023 11:34:11 +0000
Message-ID: <254428.rc1321406079@nixpkgs.nixlore.dev>
In-Reply-To: <254428.rc1320875641@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.rc1320875641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1321406079
X-GitHub-Login: ianliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +in stdenv.mkDerivation {
> +  inherit pname version;
> +  src = fetchurl { inherit url sha256; };
> +  nativeBuildInputs = [ dpkg autoPatchelfHook wrapQtAppsHook ];
> +  buildInputs = [ qtbase libGLU ];
> +  unpackPhase = ''
> +    dpkg-deb -x $src .
> +  '';

Removed unpackPhase, thanks!
