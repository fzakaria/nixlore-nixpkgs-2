From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 22 Aug 2023 12:07:13 +0000
Message-ID: <221318.rc1301543255@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.190886c5cca5@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.190886c5cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1301543255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/wrapper.nix b/pkgs/servers/matrix-synapse/wrapper.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pluginsEnv = matrix-synapse-unwrapped.python.buildEnv.override {
> +    extraLibs = plugins;
> +  };
> +
> +  searchPath = lib.makeSearchPathOutput "lib" matrix-synapse-unwrapped.python.sitePackages (extraPackages ++ [ pluginsEnv ]);
> +in
> +stdenv.mkDerivation {
> +  name = (lib.appendToName "wrapped" matrix-synapse-unwrapped).name;

According to the contributing guide this should have a pname and version.
