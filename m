From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Fri, 12 Feb 2021 16:50:27 +0000
Message-ID: <112764.c778309886@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778309886
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should introduce a solution that allows us to do changes to the hash calculation without always updating all hashes. A seemingly good way to do this is to introduce a `cargoTarballHashVersion` (defaulting to `0`) argument to `buildRustPackage`. We can then condition any change of hash calculation to only happen when `cargoTarballHashVersion` is above a certain value. In this case we would make the `name` passed to `fetchCargoTarball` be different for when `cargoTarballHashVersion >= 1`. This then doesn't break any existing hashes, doesn't need any treewide updates, and still allows users to specify `cargoTarballHashVersion = 1` when calling `buildRustPackage` for the new behavior.
