From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoscope: init at 6.14.44-4r5870
Date: Sat, 06 Nov 2021 08:55:00 +0000
Message-ID: <123511.rc744101827@nixpkgs.nixlore.dev>
In-Reply-To: <123511.patch.85fce57861be@nixpkgs.nixlore.dev>
References: <123511@nixpkgs.nixlore.dev> <123511.patch.85fce57861be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123511#discussion_r744101827
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/picoscope/default.nix b/pkgs/applications/science/electronics/picoscope/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +        };
> +    };
> +
> +  scopePkgs = lib.mapAttrs scopePkg sources;
> +
> +in stdenv.mkDerivation rec {
> +  pname = "picoscope";
> +  inherit (sources.picoscope) version;

Causes eval error since aarch64-darwin doesn't have a source version - needs a fallback or a short-circuit so this doesn't evaluate
