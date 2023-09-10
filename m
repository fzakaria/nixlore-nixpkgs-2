From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sun, 10 Sep 2023 22:37:08 +0000
Message-ID: <254428.rc1320875641@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1320875641
X-GitHub-Login: wegank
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

Is this really necessary? `dpkg` has a setup hook to do this automatically.
