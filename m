From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 17:42:47 +0000
Message-ID: <208376.rc1063645650@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063552589@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063552589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063645650
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ava-labs";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uim2Q3LvNEV0C5/gFdAiXKy2oKbhhc/ifRyz5BIh6zE=";
> +  };
> +buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
> +

went with `fetchpatch` so we do not need to check in the file
