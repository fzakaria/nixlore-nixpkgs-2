From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Sun, 26 Mar 2023 23:21:48 +0000
Message-ID: <222273.rc1148669564@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1148669564
X-GitHub-Login: SuperSandro2000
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

```suggestion
      export HOME=$TMPDIR
```
otherwise we could place some files in the source code where it shouldn't really be
