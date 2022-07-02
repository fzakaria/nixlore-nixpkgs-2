From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sat, 02 Jul 2022 18:07:23 +0000
Message-ID: <179159.c1172938082@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1172938082
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is broken:

```
error: attribute 'secure' missing

       at /Users/Atemu/Projects/nixpkgs/pkgs/development/python-modules/urllib3/default.nix:29:8:

           28|   propagatedBuildInputs = passthru.optional-dependencies.brotli
           29|     ++ passthru.optional-dependencies.secure;
             |        ^
           30|
(use '--show-trace' to show detailed location information)
```

That obviously needs to be removed aswell.

@SuperSandro2000 is it intended that the `socks` are not part of propagatedBuildInputs anymore here?
