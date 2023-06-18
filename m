From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] abseil-cpp_202301: init at 20230125.3
Date: Sun, 18 Jun 2023 21:21:55 +0000
Message-ID: <231286.c1596273148@nixpkgs.nixlore.dev>
In-Reply-To: <231286@nixpkgs.nixlore.dev>
References: <231286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231286#issuecomment-1596273148
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to remove the old versions of abseil, but there are some issues I cannot fix. I'd like to merge this PR as it is (unless someone has issues with that) and resolve the issues in separate PR.

Issues:
- `gprc` pinned to version `abseil-cpp_202206`
- `protobuf3_*` pinned to `abseil-cpp_202103`
Both packages causes massive rebuild (3k+). I can try changing them, but that should be a separate PR and most likely target staging. Unfortunately they keep two old versions in nixpkgs

- `redpanda-server` is broken
Redpanda used old version as well, but according to its' build script it should be on `202206` (see https://github.com/redpanda-data/redpanda/blob/v23.1.10/cmake/oss.cmake.in#LL220-L220 )
I've upgraded it to the correct version, but build is broken: https://github.com/NixOS/nixpkgs/pull/235240 https://github.com/NixOS/nixpkgs/pull/234753 https://github.com/NixOS/nixpkgs/pull/220193

- `dragonflydb` is broken
The build fails on master branch as well. Since there is a lot of patches it's not easy to just upgrade. Also nixpkgs has version `0.1.0`, while latest is `1.4.0`. The issue with pinned version might be resolved by just upgrading.
Also it didn't use the lib, just src, so I've changed the dependency to `fetchFromGithub`.

- `or-tools`
Doesn't compile with `202301`, but works fine with `202206`. So the pin was updated, not removed. Should be able to remove the pin with next update of `or-tools` (we are 2 minor versions behind)


@SuperSandro2000 Would you be happy with this change? I've managed to cut it down to 3 versions and we can remove the oldest one when protobuf unpins
