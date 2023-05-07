From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Sun, 07 May 2023 14:54:27 +0000
Message-ID: <215001.rc1186867328@nixpkgs.nixlore.dev>
In-Reply-To: <215001.rc1186733729@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.rc1186733729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1186867328
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = version;
> +    hash = "sha256-eWCOuGtdjBGThAyu15aerclkSWC593VGDPHJ98l30iY=";
> +  };
> +
> +  propagatedBuildInputs = [ distro attrs jsonschema six zipfile2 ];
> +
> +  postPatch = ''
> +    substituteInPlace /build/source/okonomiyaki/runtimes/tests/test_runtime.py \

both `nix build .#python310Packages.okonomiyaki .#python311Packages.okonomiyaki` and `nixpkgs-review rev 215001` cant reproduce this, what command are you running to build? Did nix cache a broken source tree perhaps?
