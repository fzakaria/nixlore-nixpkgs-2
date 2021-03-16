From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.dockertools.buildLayeredImage: support custom layer packing strategies
Date: Tue, 16 Mar 2021 11:12:59 +0000
Message-ID: <116446.c800169610@nixpkgs.nixlore.dev>
In-Reply-To: <116446@nixpkgs.nixlore.dev>
References: <116446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446#issuecomment-800169610
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhpdt as @roberth suggested, I believe we might want to slice the code in different place than what you've done in this PR, as people might want to use strategies which do not rely on popularity sorting. Currently the code structure looks like this (pseudo nix like code):

```
pathsSortedByPopularity = referencesByPopularity overallClosure
pathsWithUnnecesaryDrvsRemoved = removeUnnecesaryPath unnecessaryDrvs pathsSortedByPopularity
layerSpec = layerStrategy availableLayerCount pathsWithUnnecesaryDrvsRemoved
```

where `pathsSortedByPopularity` is an array of paths and `layerSpec` is an array of array of paths

Your implementation assumes that users always want to sort by popularity and only allows to customise how the `pathsSortedByPopularity` are packaged into layers. However It would be more flexible if a custom strategy would operate on `overallClosure` and output the final `layerSpec`. So I think the code in `streamLayeredImage` should look more like:

```
layerSpec = layerStrategy availableLayerCount unnecessaryDrvs overallClosure
```

or even:

```
layerSpec = layerStrategy availableLayerCount baseJson contentsList
```
