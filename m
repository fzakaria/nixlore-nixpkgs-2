From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Thu, 18 May 2023 20:35:17 +0000
Message-ID: <232340.c1553613389@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1553613389
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably what's making it try to look up `$out/include`. So you could figure out what changed to cause this _or_ you could resort to hacking it in e.g. a `postInstall` hook.

After further research, I suspect something similar to https://github.com/libexpat/libexpat/issues/501 is occuring in Poco; the applicable patch in Nixpkgs is this:

```nix
  # CMake files incorrectly calculate library path from dev prefix
  # https://github.com/libexpat/libexpat/issues/501
  postFixup = ''
    substituteInPlace $dev/lib/cmake/expat-${version}/expat-noconfig.cmake \
      --replace "$"'{_IMPORT_PREFIX}' $out
  '';

```

I'll test the Poco package with a similar patch.
