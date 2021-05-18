From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: init at 6.14.44-4r5870
Date: Tue, 18 May 2021 11:05:32 +0000
Message-ID: <122160.rc634274201@nixpkgs.nixlore.dev>
In-Reply-To: <122160.patch.3dedde77e26d@nixpkgs.nixlore.dev>
References: <122160@nixpkgs.nixlore.dev> <122160.patch.3dedde77e26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122160#discussion_r634274201
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/picoscope/default.nix b/pkgs/applications/science/electronics/picoscope/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +    nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    unpackPhase = ''
> +      for source in ${toString srcs}; do

For the sake of overrideability this should use the environment variable.
