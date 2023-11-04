From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.15.2 -> 1.17.5
Date: Sat, 04 Nov 2023 09:21:48 +0000
Message-ID: <254708.c1793392817@nixpkgs.nixlore.dev>
In-Reply-To: <254708@nixpkgs.nixlore.dev>
References: <254708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254708#issuecomment-1793392817
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran nix-review on the pr's branch which is staging yes.

And 9 days ago, the Darwin stdenv was broken in staging: (last two lines of output)
```
error: 1 dependencies of derivation '/nix/store/mk53lln76sd7by7rhqqappz1vk6n26h5-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/llashg58ds4464h957wqrx76kdc7i6qi-libheif-1.17.1.drv' failed to build
```
In that case you can review the PR by cherry-picking the commits on master (since the PR is a simple package update and unlikely to interact with other changes in staging).

Given that breaking changes are currently restricted (#258640), it also needs to be determined whether this update is a breaking change before merging.
