From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sat, 14 Oct 2023 01:02:05 +0000
Message-ID: <260968.rc1359022709@nixpkgs.nixlore.dev>
In-Reply-To: <260968.patch.8496f77e66be@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev> <260968.patch.8496f77e66be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#discussion_r1359022709
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit pname version;
> +    sha256 = "plFBq25H2zlvW8Vwix25P/mpmILYH+gIIor9Xrtt/l8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace '"backoff==1.10.0"' '"backoff>=1.10.0,<3"'
> +  '';

Please use `pythonRelaxeDepsHook`
