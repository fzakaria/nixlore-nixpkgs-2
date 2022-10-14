From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickstack: init at unstable-2021-01-26
Date: Fri, 14 Oct 2022 12:45:53 +0000
Message-ID: <190335.rc995720688@nixpkgs.nixlore.dev>
In-Reply-To: <190335.patch.563733036d51@nixpkgs.nixlore.dev>
References: <190335@nixpkgs.nixlore.dev> <190335.patch.563733036d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190335#discussion_r995720688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quickstack/default.nix b/pkgs/development/tools/quickstack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      # Submitted upstream: https://github.com/yoshinorim/quickstack/pull/14
> +      name = "find-deps-better.patch";
> +      url = "https://github.com/lheckemann/quickstack/commit/c6bc165e6ea3c03af8769f216f9f437d9021257b.patch";
> +      sha256 = "sha256-uCG75XAQQLcnye9S/MeIP77xhIVFOrF5MIni0941LVs=";
> +    })
> +  ];

```suggestion

  src = fetchFromGitHub {
    owner = "yoshinorim";
    repo = "quickstack";
    rev = "b853629a55fb7494b40c3bc52c743b428c73e39e";
    sha256 = "1jzl37rmipk8n9s5sl8xrp1bhxgc0607qcpn74px0dli2xm9cvb2";
  };

  patches = [
    (fetchpatch {
      # Submitted upstream: https://github.com/yoshinorim/quickstack/pull/14
      name = "find-deps-better.patch";
      url = "https://github.com/lheckemann/quickstack/commit/c6bc165e6ea3c03af8769f216f9f437d9021257b.patch";
      sha256 = "sha256-uCG75XAQQLcnye9S/MeIP77xhIVFOrF5MIni0941LVs=";
    })
  ];

  nativeBuildInputs = [ cmake pkg-config ];

  buildInputs = [ libiberty libelf binutils-unwrapped zlib ];
```
