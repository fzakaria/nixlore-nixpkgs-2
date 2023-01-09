From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscclip: init at 0.4.1
Date: Mon, 09 Jan 2023 10:54:03 +0000
Message-ID: <202587.rc1064507646@nixpkgs.nixlore.dev>
In-Reply-To: <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
References: <202587@nixpkgs.nixlore.dev> <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202587#discussion_r1064507646
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oscclip/default.nix b/pkgs/tools/misc/oscclip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rumpelsepp";
> +    repo = "oscclip";
> +    rev = "v${version}";
> +    sha256 = "sha256-WQvZn+SWamEqEXPutIZVDZTIczybtHUG9QsN8XxUeg8=";
> +  };
> +
> +  buildInputs = with python3Packages; [ poetry-core ];

As this is a build-time dependency, I think this should be `nativeBuildInputs`.

I wasn't sure, so I did a quick grep. I only found one case that isn't marked as a native input.
