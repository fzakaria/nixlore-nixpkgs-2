From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbdoom-3-bfg: 1.4.0 -> 1.5.0
Date: Sat, 29 Apr 2023 20:17:51 +0000
Message-ID: <228952.c1528864543@nixpkgs.nixlore.dev>
In-Reply-To: <228952@nixpkgs.nixlore.dev>
References: <228952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228952#issuecomment-1528864543
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a tiny patch on darwin:

```nix
  postPatch = ''
    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
      --replace "AppleClang" "Clang"
  '';
```
