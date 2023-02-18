From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-jwt: init at 1.3.1
Date: Sat, 18 Feb 2023 02:39:56 +0000
Message-ID: <216873.rc1110524098@nixpkgs.nixlore.dev>
In-Reply-To: <216873.patch.b01d0ee15c81@nixpkgs.nixlore.dev>
References: <216873@nixpkgs.nixlore.dev> <216873.patch.b01d0ee15c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216873#discussion_r1110524098
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jwt/default.nix b/pkgs/development/python-modules/python-jwt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    freezegun
> +    pytest

`cryptography` should be the only propagatedBuildInputs: https://github.com/GehirnInc/python-jwt/blob/068db420c9ae957925daf0f5a2baa9319ac20c82/setup.py#L27

The rest might find their place in nativeCheckInputs (also there is pytestCheckHook)
