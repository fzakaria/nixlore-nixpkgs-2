From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysim: init at unstable-2023-08-11
Date: Sun, 20 Aug 2023 19:01:55 +0000
Message-ID: <248897.rc1299421794@nixpkgs.nixlore.dev>
In-Reply-To: <248897.patch.980b0a920649@nixpkgs.nixlore.dev>
References: <248897@nixpkgs.nixlore.dev> <248897.patch.980b0a920649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248897#discussion_r1299421794
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "osmocom";
> +    repo = "pysim";
> +    rev = "09ff0e2b433b7143d5b40b4494744569b805e554";
> +    hash = "sha256-7IwIovGR0GcS1bidSqoytmombK6NkLSVAfKB2teW2JU=";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's#smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu#smpp.pdu#' setup.py

small nitpick but we probably want `substituteInPlace` here since it's the default in nixpkgs
