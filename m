From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Sun, 14 Feb 2021 18:33:35 +0000
Message-ID: <112764.c778820604@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778820604
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like @Infinisil's suggestion to implement a `cargoTarballHashVersion` feature after or in conjunction with this patch - in other words I don't think we can avoid this one last "treewide" checksum recalculation.

Alternatively, we could have an optional attribute `cargoDepsName` or `cargoName` in `buildRustPackage`, which still defaults to `${pname}-${version}`. Then no hashes have to be updated, and you could still address #112763 by setting `cargoDepsName = name` in your derivations. Then we could flip the switch tree-wide at our convenience.

I see the benefits of versioning in the future, on the other hand it will also make the interface more complicated. `cargoDepsName` would just use an existing argument attribute of `fetchCaroTarball`.
