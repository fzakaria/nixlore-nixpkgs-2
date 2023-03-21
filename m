From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mellowplayer: mark broken on darwin
Date: Tue, 21 Mar 2023 09:03:08 +0000
Message-ID: <222280.c1477480812@nixpkgs.nixlore.dev>
In-Reply-To: <222280@nixpkgs.nixlore.dev>
References: <222280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222280#issuecomment-1477480812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick hack for the framework errors is

```nix
  postPatch = ''
    sed -i "31,32d" cmake/Macros.cmake
  '';
  env.NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework Carbon -framework Cocoa";
```

However, other errors exist, so LGTM.
