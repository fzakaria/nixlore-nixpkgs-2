From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Fri, 07 Oct 2022 16:26:40 +0000
Message-ID: <194544.c1271801443@nixpkgs.nixlore.dev>
In-Reply-To: <194544@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#issuecomment-1271801443
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is already there, just need to in file `nixos/tests/all-tests.nix` replace:
```
  peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube.nix {}
```
to
```
  peertube = handleTestOn [ "x86_64-linux""x86_64-darwin" "aarch64-darwin" ] ./web-apps/peertube.nix {}
```
