From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2: 1.51.0 -> 1.54.0
Date: Wed, 12 Jul 2023 10:02:21 +0000
Message-ID: <234676.c1632215952@nixpkgs.nixlore.dev>
In-Reply-To: <234676@nixpkgs.nixlore.dev>
References: <234676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234676#issuecomment-1632215952
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream also removed the C++ `boost-asyncio` wrapper which got moved to [an extra repo](https://github.com/nghttp2/nghttp2-asio). Can you please add that as a package? Here's what works for me in my `foo.nix`:
```nix
  nghttp2_asio = pkgs.stdenv.mkDerivation rec {
    pname = "nghttp2-asio";
    version = "0.0.20230712.0";

    src = pkgs.fetchFromGitHub {
      owner = "nghttp2";
      repo = "nghttp2-asio";
      rev = "e877868abe06a83ed0a6ac6e245c07f6f20866b5";
      sha256 = "sha256-XQXRHLz0kvaIQq1nbqkJnETHR51FXMB1P9F/hQeZh6A=";
    };

    nativeBuildInputs = [
      cmake
      nghttp2
      openssl
      boost
    ];
  };
```
