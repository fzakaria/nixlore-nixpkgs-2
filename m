From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Fri, 07 Oct 2022 09:40:32 +0000
Message-ID: <194544.c1271361803@nixpkgs.nixlore.dev>
In-Reply-To: <194544@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#issuecomment-1271361803
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed replace:
```
platforms = [ "x86_64-linux" ] ++ platforms.darwin;
```
to
```
platforms = [ "x86_64-linux" "darwin" ];
```

And in file `nixos/tests/all-tests.nix` replace:
```
  peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube.nix {}
```
to
```
  peertube = handleTestOn [ "x86_64-linux" "darwin" ] ./web-apps/peertube.nix {}
```
