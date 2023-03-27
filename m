From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 27 Mar 2023 08:57:30 +0000
Message-ID: <222273.rc1149002106@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1148669564@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1148669564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1149002106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +  preConfigure =
> +    ''
> +      export CC="${backendStdenv.cc}/bin/cc";
> +      export CXX="${backendStdenv.cc}/bin/c++";
> +    ''
> +    # Upstream's setup.py tries to write cache somewhere in ~/
> +    + ''
> +      export HOME=$PWD

I'll see if this builds
