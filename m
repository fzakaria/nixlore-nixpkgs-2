From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 21:20:29 +0000
Message-ID: <222273.rc1145421375@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1145409066@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1145409066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1145421375
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  propagatedBuildInputs = [
> +    filelock
> +  ];
> +
> +
> +  # Avoid GLIBCXX mismatch with other cuda-enabled python packages
> +  env.CC = "${backendStdenv.cc}/bin/cc";
> +  env.CXX = "${backendStdenv.cc}/bin/c++";

I've no idea how ffcv's checkPhase ran through without errors this time, but not before I used `env.CC` o_0
